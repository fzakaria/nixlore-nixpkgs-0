From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lk-jwt-service: 0.10.0 -> 0.11.0
Date: Thu, 10 Dec 2026 01:04:05 +0000
Message-ID: <600114.patch.a4ab859f489a@nixpkgs.nixlore.dev>
In-Reply-To: <600114@nixpkgs.nixlore.dev>
References: <600114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600114/commits/a4ab859f489a079b1f311394f387424b4c187bbc
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/element-hq/lk-jwt-service/compare/v0.10.0...v0.11.0

Changelog: https://github.com/element-hq/lk-jwt-service/releases/tag/v0.11.0
---
 doc/release-notes/rl-2705.section.md       |  3 +++
 pkgs/by-name/lk/lk-jwt-service/package.nix | 13 ++++++++++---
 2 files changed, 13 insertions(+), 3 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 1398cd082f29..c4596dbc48a8 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -40,6 +40,9 @@
 - `buildDartApplication` and `buildFlutterApplication` now enable `strictDeps` and `structuredAttrs` by default.
   The `extraWrapProgramArgs` argument now expects a list rather than a string.
 
+- `lk-jwt-service` has been updated to 0.11.0, which contains several breaking changes. Most importantly, appservice mode is no longer optional.
+  See the upstream [release notes](https://github.com/element-hq/lk-jwt-service/releases/tag/v0.11.0) and documentation for details.
+
 - `hpx` has been updated from 1.11.0 to 2.0.0. C++20 is now required, `tag_invoke` customization has been removed, and HPX's senders/receivers implementation has been replaced by [stdexec](https://github.com/NVIDIA/stdexec). See the [upstream release notes](https://docs.hpx.dev/latest/html/releases/whats_new_2_0_0.html).
 
 - `egglog` has been updated from 0.4.0 to 3.0.0, with breaking language changes. See the [upstream changelog](https://github.com/egraphs-good/egglog/blob/v3.0.0/CHANGELOG.md).
diff --git a/pkgs/by-name/lk/lk-jwt-service/package.nix b/pkgs/by-name/lk/lk-jwt-service/package.nix
index 17088294e4cc..d7d884f03682 100644
--- a/pkgs/by-name/lk/lk-jwt-service/package.nix
+++ b/pkgs/by-name/lk/lk-jwt-service/package.nix
@@ -10,7 +10,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "lk-jwt-service";
-  version = "0.10.0";
+  version = "0.11.0";
 
   __structuredAttrs = true;
 
@@ -18,10 +18,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "element-hq";
     repo = "lk-jwt-service";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wZCIWkq1dwoj0Se86jHw0EIGAFUkiOZ+Dc94oTr+6a0=";
+    hash = "sha256-04GjiGizpO/cbENwsl6y/JYgliSSWFYQVWNehJoLlHA=";
   };
 
-  cargoHash = "sha256-lUsjLpTYZvPJc3UIxKwiMOiJZb2+w8Ju00gn7wxcVGY=";
+  cargoHash = "sha256-huSgbN7CsCZwWw8IuBZXkFR9Tc5Uesguunlrzfn5f1M=";
 
   buildInputs = [
     aws-lc
@@ -38,6 +38,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     cacert
   ];
 
+  checkFlags = [
+    # these error out if they can't find /etc/resolv.conf
+    "--skip=helper::tests::test_exchange_openid_userinfo_success"
+    "--skip=helper::tests::test_federation_client_resolves_explicit_port"
+    "--skip=helper::tests::test_federation_client_resolves_ip_literals"
+  ];
+
   passthru.tests = nixosTests.lk-jwt-service;
 
   meta = {
