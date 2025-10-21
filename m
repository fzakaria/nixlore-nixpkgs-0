From: "ajbt200128" <ajbt200128@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: curl: fails to build with gnutls
Date: Tue, 21 Oct 2025 17:47:14 +0000
Message-ID: <454275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454275
X-GitHub-Login: ajbt200128
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When building curl with gnutls and without openssl, it fails to build due to missing ngtcp2-gnutls. Seems like this is from https://github.com/NixOS/nixpkgs/pull/435914

### Steps to reproduce

On the unstable channel:
```
nix repl
nix-repl> :l <nixpkgs>  
nix-repl> :b curl.override { gnutlsSupport = true; opensslSupport = false; }
```
### Expected behaviour

curl builds

### Screenshots

_No response_

### Relevant log output
```console
bash-5.2# nixos-rebuild switch --upgrade
bash: nixos-rebuild: command not found
bash-5.2# nix repl
Nix 2.32.1
Type :? for help.
nix-repl> :l <nixpkgs>                                                       
Added 26049 variables.
"64tass", "7z2hashcat", AAAAAASomeThingsFailToEvaluate, AMB-plugins, ArchiSteamFarm, AusweisApp2, BeatSaberModManager, CHOWTapeModel, ChowCentaur, ChowKick, ChowPhaser, CoinMP, CuboCore, DisnixWebService, EBTKS, EmptyEpsilon, FIL-plugins, Fabric, HentaiAtHome, LAStools
... and 26029 more; view with :ll

nix-repl> :b curl.override { gnutlsSupport = true; opensslSupport = false; }
error: Cannot build '/nix/store/0hvh9f7m7d69axxyfhprqzj17sr4vhb5-curl-8.16.0.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/css4rpp8fc3glkm6ha680ay9jxsylmsa-curl-8.16.0-devdoc
         /nix/store/hlxla0rjjdqmqga9yb5my52lynbqdyh1-curl-8.16.0
         /nix/store/jsyn09183fh8wcik5sh8kv4zfixm3yvk-curl-8.16.0-bin
         /nix/store/p4n5w8vd078f6s4pvai9micmaw6j8m9k-curl-8.16.0-debug
         /nix/store/v382cj2928c5rwrk54q956v8w6g79nqw-curl-8.16.0-dev
         /nix/store/x964z9b5x1wiv4yzchmfy2arpd1dbf69-curl-8.16.0-man
       Last 25 log lines:
       >   CC       vtls/libcurlu_la-openssl.lo
       >   CC       vtls/libcurlu_la-rustls.lo
       >   CC       vtls/libcurlu_la-schannel.lo
       >   CC       vtls/libcurlu_la-schannel_verify.lo
       >   CC       vtls/libcurlu_la-vtls.lo
       >   CC       vtls/libcurlu_la-vtls_scache.lo
       >   CC       vtls/libcurlu_la-vtls_spack.lo
       >   CC       vtls/libcurlu_la-wolfssl.lo
       >   CC       vtls/libcurlu_la-x509asn1.lo
       >   CC       vquic/libcurlu_la-curl_ngtcp2.lo
       >   CC       vquic/libcurlu_la-curl_osslq.lo
       >   CC       vquic/libcurlu_la-curl_quiche.lo
       >   CC       vquic/libcurlu_la-vquic.lo
       >   CC       vquic/libcurlu_la-vquic-tls.lo
       >   CC       vssh/libcurlu_la-libssh.lo
       > vquic/curl_ngtcp2.c:42:10: fatal error: ngtcp2/ngtcp2_crypto_gnutls.h: No such file or directory
       >    42 | #include <ngtcp2/ngtcp2_crypto_gnutls.h>
       >       |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > compilation terminated.
       > make[2]: *** [Makefile:4756: vquic/libcurlu_la-curl_ngtcp2.lo] Error 1
       > make[2]: *** Waiting for unfinished jobs....
       > make[2]: Leaving directory '/nix/var/nix/builds/nix-254-114672912/curl-8.16.0/lib'
       > make[1]: *** [Makefile:1658: all] Error 2
       > make[1]: Leaving directory '/nix/var/nix/builds/nix-254-114672912/curl-8.16.0/lib'
       > make: *** [Makefile:620: all-recursive] Error 1
       For full logs, run:
         nix-store -l /nix/store/0hvh9f7m7d69axxyfhprqzj17sr4vhb5-curl-8.16.0.drv
[1 built (1 failed), 94 copied (556.3 MiB), 114.3 MiB DL]
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 5.15.49-linuxkit-pr`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.32.1`
 - channels(root): `"nixos, nixpkgs"`
 - nixpkgs: `/nix/store/4wqfgriv9p2f62d6sqwx9wd2rb46mvn7-nixpkgs/nixpkgs`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/454275
