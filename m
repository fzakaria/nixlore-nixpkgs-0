From: "blenderfreaky" <blenderfreaky@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ivpn{,-service,-ui}: apply suggestions
Date: Thu, 04 Dec 2025 23:21:16 +0000
Message-ID: <467943.patch.c958628e418f@nixpkgs.nixlore.dev>
In-Reply-To: <467943@nixpkgs.nixlore.dev>
References: <467943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467943/commits/c958628e418f624c47257a3f1dbb4d85205dc206
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/iv/ivpn-service/package.nix | 16 ++++++----------
 pkgs/by-name/iv/ivpn-ui/package.nix      | 13 +++++--------
 pkgs/by-name/iv/ivpn/package.nix         | 16 ++++++----------
 3 files changed, 17 insertions(+), 28 deletions(-)

diff --git a/pkgs/by-name/iv/ivpn-service/package.nix b/pkgs/by-name/iv/ivpn-service/package.nix
index ef53b966ade9..98db81a7c214 100644
--- a/pkgs/by-name/iv/ivpn-service/package.nix
+++ b/pkgs/by-name/iv/ivpn-service/package.nix
@@ -14,13 +14,9 @@
   util-linux,
   nix-update-script,
 }:
-
-let
-  version = "3.15.0";
-in
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "ivpn-service";
-  inherit version;
+  version = "3.15.0";
 
   buildInputs = [ wirelesstools ];
   nativeBuildInputs = [ makeWrapper ];
@@ -28,7 +24,7 @@ buildGoModule rec {
   src = fetchFromGitHub {
     owner = "ivpn";
     repo = "desktop-app";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-Y+oW/2WDkH/YydR+xSzEHPdCNKTmmsV4yEsju+OmDYE=";
   };
 
@@ -65,7 +61,7 @@ buildGoModule rec {
   ldflags = [
     "-s"
     "-w"
-    "-X github.com/ivpn/desktop-app/daemon/version._version=${version}"
+    "-X github.com/ivpn/desktop-app/daemon/version._version=${finalAttrs.version}"
     "-X github.com/ivpn/desktop-app/daemon/version._time=1970-01-01"
   ];
 
@@ -95,7 +91,7 @@ buildGoModule rec {
   meta = {
     description = "Official IVPN Desktop app service daemon";
     homepage = "https://www.ivpn.net/apps";
-    changelog = "https://github.com/ivpn/desktop-app/releases/tag/v${version}";
+    changelog = "https://github.com/ivpn/desktop-app/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [
       urandom
@@ -103,4 +99,4 @@ buildGoModule rec {
     ];
     mainProgram = "ivpn-service";
   };
-}
+})
diff --git a/pkgs/by-name/iv/ivpn-ui/package.nix b/pkgs/by-name/iv/ivpn-ui/package.nix
index f7d6444e82a8..8c5a79d4b851 100644
--- a/pkgs/by-name/iv/ivpn-ui/package.nix
+++ b/pkgs/by-name/iv/ivpn-ui/package.nix
@@ -9,17 +9,14 @@
   makeWrapper,
   ivpn-service,
 }:
-let
-  version = "3.15.0";
-in
-buildNpmPackage {
+buildNpmPackage (finalAttrs: {
   pname = "ivpn-ui";
-  inherit version;
+  version = "3.15.0";
 
   src = fetchFromGitHub {
     owner = "ivpn";
     repo = "desktop-app";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-Y+oW/2WDkH/YydR+xSzEHPdCNKTmmsV4yEsju+OmDYE=";
   };
 
@@ -85,9 +82,9 @@ buildNpmPackage {
     mainProgram = "ivpn-ui";
     homepage = "https://www.ivpn.net";
     downloadPage = "https://github.com/ivpn/desktop-app";
-    changelog = "https://github.com/ivpn/desktop-app/releases/tag/v${version}";
+    changelog = "https://github.com/ivpn/desktop-app/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ blenderfreaky ];
     platforms = [ "x86_64-linux" ];
   };
-}
+})
diff --git a/pkgs/by-name/iv/ivpn/package.nix b/pkgs/by-name/iv/ivpn/package.nix
index 77588419d9be..76c74c08932a 100644
--- a/pkgs/by-name/iv/ivpn/package.nix
+++ b/pkgs/by-name/iv/ivpn/package.nix
@@ -5,20 +5,16 @@
   wirelesstools,
   nix-update-script,
 }:
-
-let
-  version = "3.15.0";
-in
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "ivpn";
-  inherit version;
+  version = "3.15.0";
 
   buildInputs = [ wirelesstools ];
 
   src = fetchFromGitHub {
     owner = "ivpn";
     repo = "desktop-app";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-Y+oW/2WDkH/YydR+xSzEHPdCNKTmmsV4yEsju+OmDYE=";
   };
 
@@ -30,7 +26,7 @@ buildGoModule rec {
   ldflags = [
     "-s"
     "-w"
-    "-X github.com/ivpn/desktop-app/daemon/version._version=${version}"
+    "-X github.com/ivpn/desktop-app/daemon/version._version=${finalAttrs.version}"
     "-X github.com/ivpn/desktop-app/daemon/version._time=1970-01-01"
   ];
 
@@ -43,7 +39,7 @@ buildGoModule rec {
   meta = {
     description = "Official IVPN Desktop app";
     homepage = "https://www.ivpn.net/apps";
-    changelog = "https://github.com/ivpn/desktop-app/releases/tag/v${version}";
+    changelog = "https://github.com/ivpn/desktop-app/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [
       urandom
@@ -51,4 +47,4 @@ buildGoModule rec {
     ];
     mainProgram = "ivpn";
   };
-}
+})
