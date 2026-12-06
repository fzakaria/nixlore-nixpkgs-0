From: "Jinser Kafka" <aimer@purejs.icu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] egglog: 0.4.0 -> 3.0.0; add jinser to maintainers
Date: Sun, 06 Dec 2026 17:29:21 +0000
Message-ID: <598381.patch.0bdb4cffa9cc@nixpkgs.nixlore.dev>
In-Reply-To: <598381@nixpkgs.nixlore.dev>
References: <598381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598381/commits/0bdb4cffa9ccc09f4cce9c6a18712058f1c31bcc
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2705.section.md |  2 ++
 pkgs/by-name/eg/egglog/package.nix   | 12 ++++++++----
 2 files changed, 10 insertions(+), 4 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index f1c47776f5a8..b0d3cef89d37 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -38,6 +38,8 @@
 
 - `hpx` has been updated from 1.11.0 to 2.0.0. C++20 is now required, `tag_invoke` customization has been removed, and HPX's senders/receivers implementation has been replaced by [stdexec](https://github.com/NVIDIA/stdexec). See the [upstream release notes](https://docs.hpx.dev/latest/html/releases/whats_new_2_0_0.html).
 
+- `egglog` has been updated from 0.4.0 to 3.0.0, with breaking language changes. See the [upstream changelog](https://github.com/egraphs-good/egglog/blob/v3.0.0/CHANGELOG.md).
+
 - `suitesparse` no longer builds GraphBLAS, LAGraph and Mongoose. Use `suitesparse-graphblas`, `suitesparse-lagraph` and `mongoose` instead.
 
 - The default Android NDK version has been raised to 30, and the default SDK version to 37.
diff --git a/pkgs/by-name/eg/egglog/package.nix b/pkgs/by-name/eg/egglog/package.nix
index 23f0c3b369d1..da8d313350ba 100644
--- a/pkgs/by-name/eg/egglog/package.nix
+++ b/pkgs/by-name/eg/egglog/package.nix
@@ -2,23 +2,26 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "egglog";
-  version = "0.4.0";
+  version = "3.0.0";
 
   src = fetchFromGitHub {
     owner = "egraphs-good";
     repo = "egglog";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-j+3qknmezKqHVxvfmG9oPFtWOzJsimGXYe5PWX694mI=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-TY7GsN2Jh1P6tAf65dOtwXuK5Yhj68wqaKrGCXM6uU0=";
   };
 
-  cargoHash = "sha256-gWccsWZCOucNP6M6cJqCMF8emwzqLXkaRm/huK4ARTs=";
+  cargoHash = "sha256-ehjJ3wuhyvHR5LgrGWhwDVgBohIuIFXhLZ7x3akINhs=";
 
   useNextest = true;
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Fixpoint reasoning system that unifies Datalog and equality saturation";
     mainProgram = "egglog";
@@ -26,6 +29,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       XBagon
+      jinser
     ];
   };
 })
