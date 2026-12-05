From: "toots" <toots@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] liquidsoap: 2.4.6 -> 2.4.7
Date: Sat, 05 Dec 2026 18:42:53 +0000
Message-ID: <598057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598057
X-GitHub-Login: toots
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Security release fixing two vulnerabilities:

- [LSA-2026-001](https://www.liquidsoap.info/security/LSA-2026-001/) / [GHSA-x37h-c7cv-w5rc](https://github.com/savonet/liquidsoap/security/advisories/GHSA-x37h-c7cv-w5rc): `http.transport.ssl` does not verify the server hostname (CVSS 7.4).
- [LSA-2026-002](https://www.liquidsoap.info/security/LSA-2026-002/) / [GHSA-x4w9-8j53-cv66](https://github.com/savonet/liquidsoap/security/advisories/GHSA-x4w9-8j53-cv66): path traversal in `harbor.http.static` / `output.harbor.hls` (CVSS 7.5).

Release: https://github.com/savonet/liquidsoap/releases/tag/v2.4.7

2.4.7 only adds these fixes and two small bug fixes to 2.4.6, with no dependency change. Please backport to release-26.11, which ships 2.4.6. release-26.05 ships 2.4.4 and is affected too.

The source now comes from the release tarball in `savonet/liquidsoap-release-assets`, the one opam uses, rather than the GitHub tag archive: release tags can be moved when a release is re-rolled, and the `v2.4.6` tag no longer matches the hash in nixpkgs.

I am the upstream maintainer. I could not build it locally, so I am relying on CI for the build.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/598057
base-commit: 0a42fc3492f4e750c1de652abcf56136950c240f
