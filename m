From: "arcayr" <arcayr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] apacheHttpd: 2.4.69 -> 2.4.71
Date: Thu, 12 Nov 2026 12:14:06 +0000
Message-ID: <587162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587162
X-GitHub-Login: arcayr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes cve-2026-119618, cve-2026-109163, cve-2026-106023.

> Changes with Apache 2.4.71
>
>   *) SECURITY: CVE-2026-119618: mod_http2: heap corruption and RCE in
>      assign_headers (cve.mitre.org)
>      Concurrent Execution using Shared Resource with Improper
>      Synchronization vulnerability in Apache HTTP Server's mod_http2
>      in assign_headers() can lead to RCE.
>      This issue affects Apache HTTP Server: from 2.4.55 through
>      2.4.70.
>      Affected releases of mod_h2 from GitHub: from 2.0.8 through
>      2.0.42.
>      Credits: Anthropic's OSS Scanner, as vulnerability
>      ANT-2026-MAPKT6MZ
>
>   *) SECURITY: CVE-2026-109163: mod_vhost_alias 1 byte stack buffer
>      overwrite (after CVE-2026-63292) (cve.mitre.org)
>      Stack-based buffer overflow vulnerability in Apache HTTP
>      Server's mod_vhost_alias (afterÂ CVE-2026-63292)
>      This issue affects Apache HTTP Server: 2.4.69 and 2.4.70.
>      Credits: Gustavo Aiello
>
>   *) SECURITY: CVE-2026-106023: mod_md NULL pointer dereference leads
>      to child process crash (cve.mitre.org)
>      NULL pointer dereference vulnerability in Apache HTTP Server's
>      mod_md during HTTP request processing.
>      This issue affects Apache HTTP Server: from 2.4.30 through
>      2.4.70.
>      Credits: hexb1n, Yang Song, and JiaSheng He of 360 Vulnerability
>      Research Institute, working with 360 TuLongFeng.
>
>   *) mod_md: MDHttpProxy and MDCACertificateFile can now be set per MDomain.
>      New directive MDHttpProxyCACertificateFile sets the CA certificates
>      used to verify an HTTPS proxy.
>      [Michael Kaufmann <mail michael-kaufmann.ch>]
>
>   *) mod_deflate: Read the gzip extra-field (FEXTRA) length as unsigned so a
>      length byte with the high bit set is no longer sign-extended, fixing
>      inflation of gzip streams that carry an extra field.
>      [arshiya tabasum <arshi bugqore.com>]
>
>   *) mod_remoteip: Apply RemoteIP{Trusted,Internal}ProxyList to the virtual host
>      they are configured in, and merge the proxy entries of the main server
>      and of the virtual host, logging a warning when both have some.
>      PR 70207.  [Arturo Bernal]
>
>   *) mod_dav: Fix handling of invalid or overflowing "Timeout:"
>      request headers, which could silently grant a lock with an
>      already-expired timeout instead of the RFC 4918 maximum.
>      PR 65788 [Arturo Bernal]
>
>   *) mod_http2: Correctly handle the asterisk-form of OPTIONS requests
>      instead of rejecting them as malformed.  PR 70195.
>      [Arturo Bernal <abernal apache.org>]
>
>   *) mod_http2: Fix duplicate logging of header limit violations.
>      [Michael Kaufmann <mail michael-kaufmann.ch>]
>
>   *) mod_http2: Fix a crash creating an HTTP/2 session with
>      "H2PushDiarySize 0" and debug logging enabled.  [Joe Orton]
>
>   *) mod_dav_lock: Fix dav_generic_load_lock_record() reading the
>      indirect-lock key length with the wrong width, which could read
>      back a wrong length on big-endian platforms. PR 70299
>      [Arturo Bernal]
>
>   *) mod_remoteip: Log a connection closed before a complete PROXY protocol
>      header was received at info level rather than as an error.  PR 63893.
>      [Joe Orton]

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

## nixpkgs-review

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review --package apacheHttpd`
Commit: `251dce1108b0efd0fb71535ebb12c0860333d06e`

---
### `x86_64-linux`

  ✅ 1 package built:

- apacheHttpd

---
GitHub: https://github.com/NixOS/nixpkgs/pull/587162
base-commit: 6cb835478d1fee0e176caf92f06d01647997d411
