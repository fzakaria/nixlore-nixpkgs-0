From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: NVIDIA version 570.181
Date: Thu, 04 Sep 2025 23:35:59 +0000
Message-ID: <440006.c3256381459@nixpkgs.nixlore.dev>
In-Reply-To: <440006@nixpkgs.nixlore.dev>
References: <440006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440006#issuecomment-3256381459
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@magicquark :facepalm: well I suppose I should've re-read the error too, especially before opening an Issue

Checking on an Arch system, it seems the `us.` sub-domain for version `570.181` totally works;

```bash
curl https://us.download.nvidia.com/XFree86/Linux-x86_64/570.181/NVIDIA-Linux-x86_64-570.181.run -o /tmp/NVIDIA-Linux-x86_64-570.181.run
#>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
#>                                  Dload  Upload   Total   Spent    Left  Speed
#> 100  358M  100  358M    0     0  19.8M      0  0:00:18  0:00:18 --:--:-- 19.2M
```

...  on the off-chance it helps, here be the version of `curl` from Arch that didn't complain about downloading;

```bash
curl --version 
#> curl 8.15.0 (x86_64-pc-linux-gnu) libcurl/8.15.0 OpenSSL/3.5.2 zlib/1.3.1 brotli/1.1.0 zstd/1.5.7 libidn2/2.3.7 libpsl/0.21.5 libssh2/1.11.1 nghttp2/1.67.0 nghttp3/1.11.0
#> Release-Date: 2025-07-16
#> Protocols: dict file ftp ftps gopher gophers http https imap imaps ipfs ipns mqtt pop3 pop3s rtsp scp sftp smb smbs smtp smtps telnet tftp ws wss
#> Features: alt-svc AsynchDNS brotli GSS-API HSTS HTTP2 HTTP3 HTTPS-proxy IDN IPv6 Kerberos Largefile libz NTLM PSL SPNEGO SSL threadsafe TLS-SRP UnixSockets zstd
```

As for the error itself, from what I could find via some web-searching is; an error code `56` with this message is caused by truncation attack mitigation features reintroduced in OpenSSL v3, some-when around 2023...  but that info is from a WP site that has two articles dedicated to this error and nothing else; `serverprobs.com`

And _solutions_ I've happened across are either as old and suggest messing with cipher-list/ssl-version stuff, which doesn't sound wise to me, or they suggest modifying the User-Agent to maybe get around request blocking...  which also doesn't smell like a good idea.

I'll try to re-run the failing rebuild to recover the lines that were truncated.  If there be an easy way to override this one package, then I'll be happy to test any ideas.

---

### Update 2025-09-05 00:03 UTC

Can for sure now confirm the `us.` sub-domain is what's poppoing `curl`'s end-of-file errors;

> `nix log /nix/store/g5dn6696z1xjzps2fd43x837874a2f90-NVIDIA-Linux-x86_64-570.181.run.drv`

```
trying https://us.download.nvidia.com/XFree86/Linux-x86_64/570.181/NVIDIA-Linux-x86_64-570.181.run
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0  358M    0  128k    0     0   107k      0  0:57:01  0:00:01  0:57:00  107k
...
  9  358M    9 32.6M    0     0   221k      0  0:27:40  0:02:31  0:25:09     0
curl: (56) OpenSSL SSL_read: OpenSSL/3.5.1: error:0A000126:SSL routines::unexpected eof while reading, errno 0
Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0  358M    0  778k    0     0   911k      0  0:06:42 --:--:--  0:06:42  911k
...
  0  358M    0 1702k    0     0  13349      0  7:49:10  0:02:10  7:47:00     0
curl: (56) OpenSSL SSL_read: OpenSSL/3.5.1: error:0A000126:SSL routines::unexpected eof while reading, errno 0
Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries 
Warning: left.

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0  358M    0 2525k    0     0  2793k      0  0:02:11 --:--:--  0:02:11 2790k
...
 10  358M   10 38.5M    0     0   261k      0  0:23:25  0:02:31  0:20:54     0
curl: (56) OpenSSL SSL_read: OpenSSL/3.5.1: error:0A000126:SSL routines::unexpected eof while reading, errno 0
Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  2  358M    2 8621k    0     0  15.5M      0  0:00:23 --:--:--  0:00:23 15.5M
  6  358M    6 24.9M    0     0  16.1M      0  0:00:22  0:00:01  0:00:21 16.1M
...
  9  358M    9 34.2M    0     0   264k      0  0:23:07  0:02:12  0:20:55     0
curl: (56) OpenSSL SSL_read: OpenSSL/3.5.1: error:0A000126:SSL routines::unexpected eof while reading, errno 0

trying https://download.nvidia.com/XFree86/Linux-x86_64/570.181/NVIDIA-Linux-x86_64-570.181.run
** Resuming transfer from byte position 35864576
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries 
Warning: left.

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download NVIDIA-Linux-x86_64-570.181.run from any mirror
```
