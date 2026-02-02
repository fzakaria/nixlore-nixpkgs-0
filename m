From: "Hyffer" <Hyffer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: curlFull: option --dns-servers: the installed libcurl version does not support this
Date: Mon, 02 Feb 2026 07:34:27 +0000
Message-ID: <451543.c3833453514@nixpkgs.nixlore.dev>
In-Reply-To: <451543@nixpkgs.nixlore.dev>
References: <451543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451543#issuecomment-3833453514
X-GitHub-Login: Hyffer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It happens again on curl 8.17.0
```
$ curl --dns-servers 8.8.8.8 https://google.com
curl: option --dns-servers: the installed libcurl version does not support this
curl: try 'curl --help' for more information

$ curl -V
curl 8.17.0 (x86_64-pc-linux-gnu) libcurl/8.17.0 OpenSSL/3.6.0 zlib/1.3.1 brotli/1.1.0 zstd/1.5.7 libidn2/2.3.8 libpsl/0.21.5 libssh2/1.11.1 nghttp2/1.67.1 ngtcp2/1.17.0 nghttp3/1.12.0 mit-krb5/1.22.1
Release-Date: 2025-11-05
Protocols: dict file ftp ftps gopher gophers http https imap imaps ipfs ipns mqtt pop3 pop3s rtsp scp sftp smb smbs smtp smtps telnet tftp
Features: alt-svc AsynchDNS brotli GSS-API HSTS HTTP2 HTTP3 HTTPS-proxy IDN IPv6 Kerberos Largefile libz NTLM PSL SPNEGO SSL threadsafe TLS-SRP UnixSockets zstd

$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.65, NixOS, 25.11 (Xantusia), 25.11.20260117.72ac591`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/j0svprv1655d13l3vbd3bnimq7wzk0s4-source
```
