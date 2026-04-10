From: "dram" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "maintainers: init kaynetik"
Date: Fri, 10 Apr 2026 05:15:41 +0000
Message-ID: <508528.patch.a81de3b1a927@nixpkgs.nixlore.dev>
In-Reply-To: <508528@nixpkgs.nixlore.dev>
References: <508528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508528/commits/a81de3b1a9279caaf68eb4a82bc68d7b2794f79f
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/yubikey-agent.nix | 1 -
 pkgs/by-name/ag/age-plugin-yubikey/package.nix    | 1 -
 pkgs/by-name/ag/age/package.nix                   | 5 +----
 pkgs/by-name/at/atuin/package.nix                 | 1 -
 pkgs/by-name/ba/bazel-buildtools/package.nix      | 1 -
 pkgs/by-name/ba/bazelisk/package.nix              | 5 +----
 pkgs/by-name/ez/eza/package.nix                   | 1 -
 pkgs/by-name/k9/k9s/package.nix                   | 1 -
 pkgs/by-name/la/lazygit/package.nix               | 1 -
 pkgs/by-name/po/podman-compose/package.nix        | 5 +----
 pkgs/by-name/po/podman-desktop/package.nix        | 1 -
 pkgs/by-name/ri/ripgrep/package.nix               | 1 -
 pkgs/by-name/so/sops/package.nix                  | 1 -
 pkgs/by-name/tf/tflint/package.nix                | 5 +----
 pkgs/by-name/tf/tfsec/package.nix                 | 1 -
 pkgs/by-name/tm/tmux/package.nix                  | 1 -
 pkgs/by-name/wi/wireguard-tools/package.nix       | 1 -
 pkgs/by-name/wi/wireguard-ui/package.nix          | 5 +----
 pkgs/by-name/zo/zoxide/package.nix                | 1 -
 19 files changed, 5 insertions(+), 34 deletions(-)

diff --git a/nixos/modules/services/security/yubikey-agent.nix b/nixos/modules/services/security/yubikey-agent.nix
index 7b3be280e0c0..0cfc34b13553 100644
--- a/nixos/modules/services/security/yubikey-agent.nix
+++ b/nixos/modules/services/security/yubikey-agent.nix
@@ -14,7 +14,6 @@ in
   meta.maintainers = with lib.maintainers; [
     philandstuff
     rawkode
-    kaynetik
   ];
 
   options = {
diff --git a/pkgs/by-name/ag/age-plugin-yubikey/package.nix b/pkgs/by-name/ag/age-plugin-yubikey/package.nix
index 543bdd51910d..10df405f10bd 100644
--- a/pkgs/by-name/ag/age-plugin-yubikey/package.nix
+++ b/pkgs/by-name/ag/age-plugin-yubikey/package.nix
@@ -43,7 +43,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
       kranzes
       vtuan10
       adamcstephens
-      kaynetik
     ];
   };
 })
diff --git a/pkgs/by-name/ag/age/package.nix b/pkgs/by-name/ag/age/package.nix
index d3ef5ec2a066..ecbb1d9d5309 100644
--- a/pkgs/by-name/ag/age/package.nix
+++ b/pkgs/by-name/ag/age/package.nix
@@ -80,9 +80,6 @@ buildGoModule (finalAttrs: {
     description = "Modern encryption tool with small explicit keys";
     license = lib.licenses.bsd3;
     mainProgram = "age";
-    maintainers = with lib.maintainers; [
-      tazjin
-      kaynetik
-    ];
+    maintainers = with lib.maintainers; [ tazjin ];
   };
 })
diff --git a/pkgs/by-name/at/atuin/package.nix b/pkgs/by-name/at/atuin/package.nix
index 1e9db1613a82..6b8a1387b8bd 100644
--- a/pkgs/by-name/at/atuin/package.nix
+++ b/pkgs/by-name/at/atuin/package.nix
@@ -72,7 +72,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
       sciencentistguy
       _0x4A6F
       rvdp
-      kaynetik
     ];
     mainProgram = "atuin";
   };
diff --git a/pkgs/by-name/ba/bazel-buildtools/package.nix b/pkgs/by-name/ba/bazel-buildtools/package.nix
index 143a674ab3be..8426f09a67a3 100644
--- a/pkgs/by-name/ba/bazel-buildtools/package.nix
+++ b/pkgs/by-name/ba/bazel-buildtools/package.nix
@@ -41,7 +41,6 @@ buildGoModule (finalAttrs: {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       elasticdog
-      kaynetik
     ];
     teams = [ lib.teams.bazel ];
   };
diff --git a/pkgs/by-name/ba/bazelisk/package.nix b/pkgs/by-name/ba/bazelisk/package.nix
index 3155d4372068..f499de78c6ea 100644
--- a/pkgs/by-name/ba/bazelisk/package.nix
+++ b/pkgs/by-name/ba/bazelisk/package.nix
@@ -32,9 +32,6 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/bazelbuild/bazelisk";
     changelog = "https://github.com/bazelbuild/bazelisk/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [
-      elasticdog
-      kaynetik
-    ];
+    maintainers = with lib.maintainers; [ elasticdog ];
   };
 })
diff --git a/pkgs/by-name/ez/eza/package.nix b/pkgs/by-name/ez/eza/package.nix
index ba6171163dbe..19293a765010 100644
--- a/pkgs/by-name/ez/eza/package.nix
+++ b/pkgs/by-name/ez/eza/package.nix
@@ -75,7 +75,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
       cafkafk
       _9glenda
       sigmasquadron
-      kaynetik
     ];
     platforms = with lib.platforms; unix ++ windows;
   };
diff --git a/pkgs/by-name/k9/k9s/package.nix b/pkgs/by-name/k9/k9s/package.nix
index 37759f5c43b2..c1e7558875b5 100644
--- a/pkgs/by-name/k9/k9s/package.nix
+++ b/pkgs/by-name/k9/k9s/package.nix
@@ -78,7 +78,6 @@ buildGoModule (finalAttrs: {
       qjoly
       devusb
       ryan4yin
-      kaynetik
     ];
   };
 })
diff --git a/pkgs/by-name/la/lazygit/package.nix b/pkgs/by-name/la/lazygit/package.nix
index 175e8686435d..1f6a1fe5e186 100644
--- a/pkgs/by-name/la/lazygit/package.nix
+++ b/pkgs/by-name/la/lazygit/package.nix
@@ -46,7 +46,6 @@ buildGoModule (finalAttrs: {
       khaneliman
       starsep
       sigmasquadron
-      kaynetik
     ];
     mainProgram = "lazygit";
   };
diff --git a/pkgs/by-name/po/podman-compose/package.nix b/pkgs/by-name/po/podman-compose/package.nix
index 01654d3c70cf..d0169a667af0 100644
--- a/pkgs/by-name/po/podman-compose/package.nix
+++ b/pkgs/by-name/po/podman-compose/package.nix
@@ -43,10 +43,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     homepage = "https://github.com/containers/podman-compose";
     license = lib.licenses.gpl2Only;
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [
-      sikmir
-      kaynetik
-    ];
+    maintainers = [ lib.maintainers.sikmir ];
     teams = [ lib.teams.podman ];
     mainProgram = "podman-compose";
   };
diff --git a/pkgs/by-name/po/podman-desktop/package.nix b/pkgs/by-name/po/podman-desktop/package.nix
index 92b1651bbded..4aee451bfef9 100644
--- a/pkgs/by-name/po/podman-desktop/package.nix
+++ b/pkgs/by-name/po/podman-desktop/package.nix
@@ -170,7 +170,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       booxter
-      kaynetik
     ];
     inherit (electron.meta) platforms;
     mainProgram = "podman-desktop";
diff --git a/pkgs/by-name/ri/ripgrep/package.nix b/pkgs/by-name/ri/ripgrep/package.nix
index 6f73c6662b66..69d06b695139 100644
--- a/pkgs/by-name/ri/ripgrep/package.nix
+++ b/pkgs/by-name/ri/ripgrep/package.nix
@@ -70,7 +70,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
       globin
       ma27
       zowoq
-      kaynetik
     ];
     mainProgram = "rg";
     platforms = lib.platforms.all;
diff --git a/pkgs/by-name/so/sops/package.nix b/pkgs/by-name/so/sops/package.nix
index 1ca994f2f58f..ef2b6bcb5509 100644
--- a/pkgs/by-name/so/sops/package.nix
+++ b/pkgs/by-name/so/sops/package.nix
@@ -66,7 +66,6 @@ buildGoModule (finalAttrs: {
     maintainers = with lib.maintainers; [
       Scrumplex
       mic92
-      kaynetik
     ];
     license = lib.licenses.mpl20;
   };
diff --git a/pkgs/by-name/tf/tflint/package.nix b/pkgs/by-name/tf/tflint/package.nix
index cfe01d58999e..bd873fcaa6b5 100644
--- a/pkgs/by-name/tf/tflint/package.nix
+++ b/pkgs/by-name/tf/tflint/package.nix
@@ -61,9 +61,6 @@ buildGo125Module (finalAttrs: {
     homepage = "https://github.com/terraform-linters/tflint";
     changelog = "https://github.com/terraform-linters/tflint/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.mpl20;
-    maintainers = with lib.maintainers; [
-      momeemt
-      kaynetik
-    ];
+    maintainers = with lib.maintainers; [ momeemt ];
   };
 })
diff --git a/pkgs/by-name/tf/tfsec/package.nix b/pkgs/by-name/tf/tfsec/package.nix
index ba0640878a39..13515402aab7 100644
--- a/pkgs/by-name/tf/tfsec/package.nix
+++ b/pkgs/by-name/tf/tfsec/package.nix
@@ -38,7 +38,6 @@ buildGoModule (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       fab
-      kaynetik
     ];
   };
 })
diff --git a/pkgs/by-name/tm/tmux/package.nix b/pkgs/by-name/tm/tmux/package.nix
index 82bff08133d7..d3907e4b164e 100644
--- a/pkgs/by-name/tm/tmux/package.nix
+++ b/pkgs/by-name/tm/tmux/package.nix
@@ -113,7 +113,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       ethancedwards8
       fpletz
-      kaynetik
     ];
   };
 })
diff --git a/pkgs/by-name/wi/wireguard-tools/package.nix b/pkgs/by-name/wi/wireguard-tools/package.nix
index 83f30ed50d46..025e1b9912b7 100644
--- a/pkgs/by-name/wi/wireguard-tools/package.nix
+++ b/pkgs/by-name/wi/wireguard-tools/package.nix
@@ -90,7 +90,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       zx2c4
       ma27
-      kaynetik
     ];
     mainProgram = "wg";
     platforms = lib.platforms.unix;
diff --git a/pkgs/by-name/wi/wireguard-ui/package.nix b/pkgs/by-name/wi/wireguard-ui/package.nix
index 916ec10327a4..0c96cf6d288a 100644
--- a/pkgs/by-name/wi/wireguard-ui/package.nix
+++ b/pkgs/by-name/wi/wireguard-ui/package.nix
@@ -75,10 +75,7 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/ngoduykhanh/wireguard-ui";
     license = lib.licenses.mit;
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [
-      bot-wxt1221
-      kaynetik
-    ];
+    maintainers = with lib.maintainers; [ bot-wxt1221 ];
     mainProgram = "wireguard-ui";
   };
 })
diff --git a/pkgs/by-name/zo/zoxide/package.nix b/pkgs/by-name/zo/zoxide/package.nix
index 4927ade45dc5..877ea5379d04 100644
--- a/pkgs/by-name/zo/zoxide/package.nix
+++ b/pkgs/by-name/zo/zoxide/package.nix
@@ -76,7 +76,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
       SuperSandro2000
       matthiasbeyer
       ryan4yin
-      kaynetik
     ];
     mainProgram = "zoxide";
   };
