From: "arcayr" <arcayr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] apacheHttpd: 2.4.71 -> 2.4.72
Date: Thu, 10 Dec 2026 07:14:17 +0000
Message-ID: <600193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600193
X-GitHub-Login: arcayr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210071417.wVFJcjUEFD1VVhBczbM0K4ezf_mwqQsa4D82fTb5_hc@z>

arcayr is pleased to announce that The Apache Software Foundation and the Apache HTTP Server Project are pleased to [announce](https://downloads.apache.org/httpd/Announcement2.4.html) the release of version 2.4.72 of the Apache HTTP Server ("httpd").

https://downloads.apache.org/httpd/CHANGES_2.4.72

fixes the following cves:
```

  *) SECURITY: CVE-2026-58577: mod_http2 Use-After-Free in nghttp2
     user_data (cve.mitre.org)
     Incomplete cleanup in mod_http2 in Apache HTTP Server 2.4.58
     through 2.4.71 leaves a stale reference to an HTTP/2 stream
     reset by the client before request processing starts.
     This issue affects Apache HTTP Server: from 2.4.58 through
     2.4.71.Â GitHub releases of mod_http2 fromÂ  v2.0.25 through
     v2.0.42 are affected.
     Credits: yuzi

  *) SECURITY: CVE-2026-141404: mod_http2 assertion in stream setup
     (cve.mitre.org)
     Reachable assertion in mod_http2 in Apache HTTP Server 2.4.55
     through 2.4.71 allows an unauthenticated client to cause a
     denial of service (child process abort, dropping concurrent
     connections) via a crafted HTTP/2 connection that sends DATA for
     a stream reset after the client's own GOAWAY. GitHub releases of
     mod_http2 from v2.0.8 through v2.0.42 are vulnerable to this
     issue.
     Users are recommended to upgrade to version 2.4.72, which fixes
     this issue.
     Credits: Aviral Srivastava

  *) SECURITY: CVE-2026-140065: mod_ssl per-directory SSLVerifyDepth
     bypass (cve.mitre.org)
     Improper certificate validation in mod_ssl in Apache HTTP Server
     2.4.20 through 2.4.71 allows a client holding a certificate
     issued by a trusted CA to access a location restricted by a
     lower per-directory SSLVerifyDepth via a certificate chain
     longer than that depth allows.
     Users are recommended to upgrade to version 2.4.72, which fixes
     this issue.
     Credits: Yuqi Qiu and Xiang Li, Nankai University, AOSP Lab

  *) SECURITY: CVE-2026-138785: mod_http2 race condition in allocator
     (cve.mitre.org)
     Race condition in the mod_http2 worker pool in Apache HTTP
     Server 2.4.55 through 2.4.71 allows a remote client to cause a
     denial of service (memory corruption and child process crash)
     via HTTP/2 request bursts timed to coincide with idle worker
     thread exit.Â GitHub releases of mod_http2 from v2.0.5 through
     v2.0.42 are affected.
     Users are recommended to upgrade to version 2.4.72, which fixes
     this issue.
     Credits: opopbear

  *) SECURITY: CVE-2026-138782: mod_http2 method pseudo-header NULL
     pointer dereference (cve.mitre.org)
     NULL pointer dereference in mod_http2 in Apache HTTP Server
     2.4.47 through 2.4.71 allows an unauthenticated client to cause
     a denial of service (child process crash) via an HTTP/2 request
     whose :method pseudo-header field exceeds LimitRequestLine and
     is not the first field of the header block. GitHub releases of
     mod_http2 from v1.15.17 through v2.0.42 are vulnerable to this
     issue.
     Users are recommended to upgrade to version 2.4.72, which fixes
     this issue.
     Credits: yyanyan1211 (GitHub/yyanyan1211)

  *) SECURITY: CVE-2026-137884: mod_http2 mmap() use-after-free
     (cve.mitre.org)
     Use after free (race condition on shared apr_mmap_t state) in
     mod_http2 in Apache HTTP Server 2.4.55 through 2.4.71 on all
     platforms allows an unauthenticated client to cause a denial of
     service (child process crash) via crafted HTTP/2 requests for
     content produced by an output filter such as mod_include, when
     EnableMMAP is on and H2CopyFiles is off.
     Users are recommended to upgrade to version 2.4.71, which fixes
     this issue.
     Credits: Craig Young

  *) SECURITY: CVE-2026-137827: mod_http2 RCE via host name lookups
     (cve.mitre.org)
     Missing synchronization in mod_http2 in Apache HTTP Server
     2.4.17 through 2.4.71 allows a remote attacker to corrupt heap
     memory and crash a child process, possibly leading to remote
     code execution, via concurrent HTTP/2 requests to a resource
     that requires a reverse DNS lookup of the client address.Â Only
     servers with HTTP/2 enabled in a configuration which performs
     reverse DNS lookups of the client address (such as "Require
     host" or "HostnameLookups On") are affected.Â All releases of
     mod_http2 from GitHub are affected by this issue.
     Users are recommended to upgrade to version 2.4.72, which fixes
     this issue.
     Credits: Bartlomiej Dmitruk at striga.ai

  *) SECURITY: CVE-2026-136280: event MPM defer_linger_chain UAF
     (cve.mitre.org)
     Race condition in the event MPM of Apache Software Foundation
     Apache HTTP Server 2.4.28 through 2.4.71 allows an
     unauthenticated remote client to trigger a use after free and
     crash a child process via sustained keep-alive connections that
     are closed while all worker threads are busy.
     Users are recommended to upgrade to version 2.4.72, which fixes
     this issue.
     Credits: Guy Moria, Factorial Security

  *) SECURITY: CVE-2026-135118: mod_authnz_ldap incorrect
     authorization with "AuthLDAPCompareDNOnServer  ON" and "Require
     ldap-dn" (cve.mitre.org)
     Incorrect authorization vulnerability in Apache HTTP Server's
     mod_authnz_ldap with both of "AuthLDAPCompareDNOnServer  ON" and
     "Require ldap-dn" configured.
     This issue affects Apache HTTP Server: from 2.4.0 through 2.4.71.
     Credits: The Apache Software Foundation

  *) SECURITY: CVE-2026-130902: htcacheclean escalation of privileges
     (cve.mitre.org)
     Race condition enabling link following in htcacheclean in Apache
     HTTP Server 2.4.71 and earlier on Unix platforms allows a local
     user with write access to the cache directory to delete files
     outside the cache directory if the htcacheclean process is run
     as root.
     Users are recommended to upgrade to version 2.4.72, which fixes
     this issue.
     Credits: sungbyeongchan

  *) SECURITY: CVE-2026-130807: mod_ssl UAF in connection shutdown
     with HTTP/2 (cve.mitre.org)
     Use after free in mod_ssl in Apache Software Foundation Apache
     HTTP Server 2.4.17 through 2.4.71 on all platforms allows an
     unauthenticated client to crash a child process or possibly
     execute arbitrary code via a TLS protocol error sent on an
     HTTP/2 connection while requests are in progress.
     Credits: Simon Scannell and Anthony Weems of the Google Cloud
     Vulnerability Research team

  *) SECURITY: CVE-2026-128881: mod_authn_socache race conditions
     (cve.mitre.org)
     A race condition in the socache retrieval path of
     mod_authn_socache in Apache HTTP Server 2.4.x through 2.4.71 on
     all platforms allows an unauthenticated client to crash worker
     processes, and probabilistically bypass Basic/Digest
     authentication to protected resources, via concurrent requests
     that are not serialised against cache stores to the
     non-thread-safe shmcb or dbm socache providers.
     Users are recommended to upgrade to version 2.4.72, which fixes
     this issue.
     Credits: Lee Hyojae

  *) SECURITY: CVE-2026-121991: mod_ssl: use after free affecting
     ssl_callback_SSLVerify with per-directory SSLVerifyClient
     (cve.mitre.org)
     Use after free in mod_ssl in Apache HTTP Server 2.4.26 through
     2.4.71 allows a remote unauthenticated attacker to crash a child
     process, or to have an unverified client certificate accepted
     for the connection and so bypass access control based on the
     certificate's identity, via a client certificate sent after the
     HTTP/1.1 request that triggered a TLS 1.2 renegotiation or TLS
     1.3 post-handshake authentication for a per-directory
     SSLVerifyClient has completed.
     Credits: Aviral Srivastava

  *) SECURITY: CVE-2026-106165: mod_ssl HTTP/2 per-location
     authentication bypass (cve.mitre.org)
     Race condition in mod_ssl in Apache HTTP Server 2.4.23 through
     2.4.71 allows an unauthenticated client to bypass a
     per-directory or per-location SSLVerifyClient require setting,
     or cause a denial of service, via concurrent HTTP/2 requests on
     a single TLS 1.2 connection.
     Users are recommended to upgrade to version 2.4.72, which fixes
     this issue.
     Credits: Tristran Jones and Phil Brass with Atredis Partners
```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review rev cbb5993ee4c3 --print-result`
Commit: `cbb5993ee4c3aa9931035fb99265ec8990e5217c`

### `x86_64-linux`

  ✅ 60 packages built:

- apacheHttpd (apacheHttpdPackages.apacheHttpd, apacheHttpdPackages_2_4.apacheHttpd, apacheHttpd_2_4)
- apacheHttpdPackages.mod_mbtiles (apacheHttpdPackages_2_4.mod_mbtiles)
- apacheHttpdPackages.mod_ocsp (apacheHttpdPackages_2_4.mod_ocsp)
- apacheHttpdPackages.mod_perl (apacheHttpdPackages_2_4.mod_perl)
- apacheHttpdPackages.mod_pkcs12 (apacheHttpdPackages_2_4.mod_pkcs12)
- apacheHttpdPackages.mod_scep (apacheHttpdPackages_2_4.mod_scep)
- apacheHttpdPackages.mod_spkac (apacheHttpdPackages_2_4.mod_spkac)
- apacheHttpdPackages.mod_ca (apacheHttpdPackages_2_4.mod_ca)
- apacheHttpdPackages.mod_timestamp (apacheHttpdPackages_2_4.mod_timestamp)
- apacheHttpdPackages.mod_wsgi3 (apacheHttpdPackages_2_4.mod_wsgi3)
- apacheHttpdPackages.mod_cspnonce (apacheHttpdPackages_2_4.mod_cspnonce)
- apacheHttpdPackages.mod_crl (apacheHttpdPackages_2_4.mod_crl)
- apacheHttpdPackages.mod_csr (apacheHttpdPackages_2_4.mod_csr)
- apacheHttpdPackages.mod_itk (apacheHttpdPackages_2_4.mod_itk)
- apacheHttpdPackages.mod_fastcgi (apacheHttpdPackages_2_4.mod_fastcgi)
- apacheHttpdPackages.mod_python (apacheHttpdPackages_2_4.mod_python)
- apacheHttpdPackages.mod_dnssd (apacheHttpdPackages_2_4.mod_dnssd)
- apacheHttpdPackages.mod_auth_mellon (apacheHttpdPackages_2_4.mod_auth_mellon)
- apacheHttpdPackages.mod_jk (apacheHttpdPackages_2_4.mod_jk)
- apacheHttpdPackages.subversion (apacheHttpdPackages_2_4.subversion)
- gnome-user-share
- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- haxe (haxe_4_3)
- haxePackages.format
- haxePackages.heaps
- haxePackages.hlopenal
- haxePackages.hlsdl
- hxcpp (haxePackages.hxcpp)
- haxePackages.hxcs
- haxePackages.hxjava
- haxePackages.hxnodejs_4
- mapcache
- gnome-terminal
- file-roller
- nautilus
- modsecurity_standalone
- nautilus-open-in-blackbox
- nautilus-open-any-terminal
- nautilus-python
- neko
- eiciel
- pantheon.file-roller-contract
- collision
- perlPackages.GoferTransporthttp (perl5Packages.GoferTransporthttp)
- nemo-seahorse
- perlPackages.mod_perl2 (perl5Packages.mod_perl2)
- perlPackages.libapreq2 (perl5Packages.libapreq2)
- code-nautilus
- gnomeExtensions.gtk4-desktop-icons-ng-ding
- mate-user-share
- gnomeExtensions.desktop-icons-ng-ding
- dropbox-cli
- insync-nautilus
- nemo-fileroller
- gnome-control-center
- papers
- sushi
- phosh
- phosh-mobile-settings
- phrog

---
GitHub: https://github.com/NixOS/nixpkgs/pull/600193
base-commit: 696cd32ccac649d67917cd8922f65ea52caf20f7
