From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking: use `libxml2_13` instead of overriding `libxml2` or vendoring
Date: Sun, 17 Aug 2025 00:19:21 +0000
Message-ID: <434341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434341
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Libxml 2.14 introduced breaking ABI changes which caused build/runtime failures in many reverse dependencies. To quickly solve them, people made overrides that change the source to the older 2.13 version, or vendored the libxml2.so.2 file.

in https://github.com/NixOS/nixpkgs/pull/421740, `libxml_2_13` was introduced to have a nicer way of using the older version. It also added 5 CVE patches, meaning the other versions are most likely vulnerable, we should switch them to `libxml_2_13`:
- CVE-2025-6021
- CVE-2025-6170
- CVE-2025-49794
- CVE-2025-49795
- CVE-2025-49796

At the time of writing this, it's only on `staging-next`, PRs should target that or `staging`: https://nixpk.gs/pr-tracker.html?pr=421740

Related packages/PRs:
- [x] https://github.com/NixOS/nixpkgs/pull/426866
- [x] https://github.com/NixOS/nixpkgs/pull/434331
- [x] https://github.com/NixOS/nixpkgs/pull/434329
- [x] https://github.com/NixOS/nixpkgs/pull/434416
- [x] https://github.com/NixOS/nixpkgs/pull/434424
- [x] https://github.com/NixOS/nixpkgs/pull/434426
- [x] https://github.com/NixOS/nixpkgs/pull/434428
- [x] ~~https://github.com/NixOS/nixpkgs/pull/434431~~ (uses new libxml already, I opened a PR due to a misunderstanding)
- [x] ~~pkgs/development/tools/analysis/hopper/default.nix~~ (uses new libxml already)
- [x] ~~pkgs/test/buildFHSEnv/default.nix~~ this is a test that uses older libxml2, it is even expected to fail, not important
- [x] ~~pkgs/by-name/wp/wpsoffice/package.nix~~ (uses new libxml already)
- [x] ~~https://github.com/NixOS/nixpkgs/pull/434465~~ (uses new libxml already, I opened a PR due to a misunderstanding)
- [x] https://github.com/NixOS/nixpkgs/pull/434467
- [x] ~~https://github.com/NixOS/nixpkgs/pull/434468~~ (uses new libxml already, I opened a PR due to a misunderstanding)
- [x] ~~pkgs/applications/editors/jetbrains/default.nix~~ uses new libxml2, doesn't vendor AFAICT

I obtained the list above by grepping for `libxml2.overrideAttrs` and by grepping for `libxml2.so` and manually filtering that list.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/434341
