From: "Michael Serajnik" <dev@mser.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tuxedo-rs: 0.3.1 -> 0.3.2
Date: Thu, 05 Nov 2026 10:24:00 +0000
Message-ID: <583557.patch.0ed78793d8d6@nixpkgs.nixlore.dev>
In-Reply-To: <583557@nixpkgs.nixlore.dev>
References: <583557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583557/commits/0ed78793d8d691b017c710571ccf6d99b53124bb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0.3.2 detects both fans on the InfinityBook Pro AMD Gen9 and Gen10.
tailord 0.3.1 detects only one, so the second fan stays idle, and with
tuxedo-drivers 4.22.0 and later the embedded controller then also
asserts PROCHOT under load and holds the CPU at its lowest clock.

tailor-gui builds from the same source, so its cargo hash changes too.

Changelog: https://github.com/AaronErhardt/tuxedo-rs/releases/tag/tailor-v0.3.2

Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit ada24634829989f36121226dff910ae796d39013)
---
 pkgs/by-name/ta/tailor-gui/package.nix | 2 +-
 pkgs/by-name/tu/tuxedo-rs/package.nix  | 6 +++---
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ta/tailor-gui/package.nix b/pkgs/by-name/ta/tailor-gui/package.nix
index f4cb6a9089d2..a0bbfdf4df8e 100644
--- a/pkgs/by-name/ta/tailor-gui/package.nix
+++ b/pkgs/by-name/ta/tailor-gui/package.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation {
       src
       sourceRoot
       ;
-    hash = "sha256-9jMy23VD+C87hg/TMXGbzAoqx76dhVOkWcQNudSwsYA=";
+    hash = "sha256-jeI98XnlzPlr6wUSdH1EDcBYLz/ZHBzQ60gviAoxdVM=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/tu/tuxedo-rs/package.nix b/pkgs/by-name/tu/tuxedo-rs/package.nix
index ab63ec33baae..7486390441ff 100644
--- a/pkgs/by-name/tu/tuxedo-rs/package.nix
+++ b/pkgs/by-name/tu/tuxedo-rs/package.nix
@@ -6,7 +6,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tuxedo-rs";
-  version = "0.3.1";
+  version = "0.3.2";
 
   # NOTE: This src is shared with tailor-gui.
   # When updating, the tailor-gui.cargoDeps hash needs to be updated.
@@ -14,13 +14,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "AaronErhardt";
     repo = "tuxedo-rs";
     rev = "tailor-v${finalAttrs.version}";
-    hash = "sha256-+NzwUs8TZsA0us9hI1UmEKdiOo9IqTRmTOHs4xmC7MY=";
+    hash = "sha256-Ma5HEZqtGVcqUOU7lkjUX/Thr0X4zbMWqIizZuC04xk=";
   };
 
   # Some of the tests are impure and rely on files in /etc/tailord
   doCheck = false;
 
-  cargoHash = "sha256-EkTLL7thZ/bBpY7TwfEsPOjJxzQ3vpxDi+sYPNAK6og=";
+  cargoHash = "sha256-jQoW4rwP/5q4PdEQ0ln/Hzn+XQcz5xI1LoWGFbuAGBo=";
 
   nativeInstallCheckInputs = [
     versionCheckHook
