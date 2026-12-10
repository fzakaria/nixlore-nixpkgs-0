From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lk-jwt-service: 0.10.1 -> 0.11.0
Date: Thu, 10 Dec 2026 01:04:05 +0000
Message-ID: <600114.patch.f781201597b0@nixpkgs.nixlore.dev>
In-Reply-To: <600114@nixpkgs.nixlore.dev>
References: <600114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600114/commits/f781201597b085f5fcbc559029500f58cc3a1f4a
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210010405.YpBK6Ct8UTWGvfLrHLvFk_boLeK-Qt6ZlE3oW-YZwxc@z>

Diff: https://github.com/element-hq/lk-jwt-service/compare/v0.10.1...v0.11.0

Changelog: https://github.com/element-hq/lk-jwt-service/releases/tag/v0.11.0
---
 doc/release-notes/rl-2705.section.md       |  3 +++
 pkgs/by-name/lk/lk-jwt-service/package.nix | 13 ++++++++++---
 2 files changed, 13 insertions(+), 3 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index f3f279c07725..f2f6ee9a4152 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -46,6 +46,9 @@
 - `buildDartApplication` and `buildFlutterApplication` now enable `strictDeps` and `structuredAttrs` by default.
   The `extraWrapProgramArgs` argument now expects a list rather than a string.
 
+- `lk-jwt-service` has been updated to 0.11.0, which contains several breaking changes. Most importantly, appservice mode is no longer optional.
+  See the upstream [release notes](https://github.com/element-hq/lk-jwt-service/releases/tag/v0.11.0) and [migration guide](https://github.com/element-hq/lk-jwt-service/blob/v0.11.0/docs/deployment.md#upgrading-an-existing-deployment) for details.
+
 - `hpx` has been updated from 1.11.0 to 2.0.0. C++20 is now required, `tag_invoke` customization has been removed, and HPX's senders/receivers implementation has been replaced by [stdexec](https://github.com/NVIDIA/stdexec). See the [upstream release notes](https://docs.hpx.dev/latest/html/releases/whats_new_2_0_0.html).
 
 - `egglog` has been updated from 0.4.0 to 3.0.0, with breaking language changes. See the [upstream changelog](https://github.com/egraphs-good/egglog/blob/v3.0.0/CHANGELOG.md).
diff --git a/pkgs/by-name/lk/lk-jwt-service/package.nix b/pkgs/by-name/lk/lk-jwt-service/package.nix
index a84045842c8b..d7d884f03682 100644
--- a/pkgs/by-name/lk/lk-jwt-service/package.nix
+++ b/pkgs/by-name/lk/lk-jwt-service/package.nix
@@ -10,7 +10,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "lk-jwt-service";
-  version = "0.10.1";
+  version = "0.11.0";
 
   __structuredAttrs = true;
 
@@ -18,10 +18,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "element-hq";
     repo = "lk-jwt-service";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Ne5NyRX5Vl66mxem9gaaAEYL+zZdbr6MGvB/8solfJk=";
+    hash = "sha256-04GjiGizpO/cbENwsl6y/JYgliSSWFYQVWNehJoLlHA=";
   };
 
-  cargoHash = "sha256-PzixNYycRNz1+3ET7KCyIlYXmVJaJDx/ihWqLAapa0A=";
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
