From: "jwfang" <jwfang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: curlFull: option --dns-servers: the installed libcurl version does not support this
Date: Mon, 13 Oct 2025 03:39:31 +0000
Message-ID: <451543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451543
X-GitHub-Login: jwfang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

```shell
curl --dns-servers 8.8.8.8 https://google.com
curl: option --dns-servers: the installed libcurl version does not support this
curl: try 'curl --help' for more information

curl -V
curl 8.16.0 (x86_64-pc-linux-gnu) libcurl/8.16.0 OpenSSL/3.5.2 zlib/1.3.1 brotli/1.1.0 zstd/1.5.7 libidn2/2.3.8 libpsl/0.21.5
 libssh2/1.11.1 nghttp2/1.67.1 ngtcp2/1.15.1 nghttp3/1.11.0 librtmp/2.3 libgsasl/2.2.2 OpenLDAP/2.6.9
Release-Date: 2025-09-10
Protocols: dict file ftp ftps gopher gophers http https imap imaps ipfs ipns ldap ldaps mqtt pop3 pop3s rtmp rtsp scp sftp sm
b smbs smtp smtps telnet tftp ws wss
Features: alt-svc AsynchDNS brotli gsasl GSS-API HSTS HTTP2 HTTP3 HTTPS-proxy IDN IPv6 Kerberos Largefile libz NTLM PSL SPNEG
O SSL threadsafe TLS-SRP UnixSockets zstd
```

### Steps to reproduce

```shell
nix-channel --list
home-manager https://github.com/nix-community/home-manager/archive/release-25.05.tar.gz
nixos-unstable https://mirrors.tuna.tsinghua.edu.cn/nix-channels/nixos-unstable-small

nix-shell -I nixpkgs=channel:nixos-unstable -p curlFull

curl --dns-servers 8.8.8.8 https://google.com
curl: option --dns-servers: the installed libcurl version does not support this
curl: try 'curl --help' for more information
```

### Expected behaviour

support --dns-servers option

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```shell
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.21.2-microsoft-standard-WSL2+, NixOS, 25.05 (Warbler), 25.05.809625.f8bded8df5ad`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixos-25.05-small, nixos-wsl"`
 - nixpkgs: `/nix/store/42gwm9w4rjm2b9zr3kbxk1kw3skda06p-nixos-25.05-small/nixos`
```

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/451543
