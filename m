From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] gnomeExtensions.argos: unstable-2025-09-25 -> 50
Date: Sun, 19 Jul 2026 17:39:10 +0000
Message-ID: <543561.patch.f8e9d6cf64ea@nixpkgs.nixlore.dev>
In-Reply-To: <543561@nixpkgs.nixlore.dev>
References: <543561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543561/commits/f8e9d6cf64ea732d6fa4588e21cb9cb808c61f08
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome/extensions/argos/default.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/desktops/gnome/extensions/argos/default.nix b/pkgs/desktops/gnome/extensions/argos/default.nix
index 5c456b369dce..e76e1b7fc90b 100644
--- a/pkgs/desktops/gnome/extensions/argos/default.nix
+++ b/pkgs/desktops/gnome/extensions/argos/default.nix
@@ -1,19 +1,18 @@
 {
   fetchFromGitHub,
   lib,
-  stdenv,
-  unstableGitUpdater,
+  stdenvNoCC,
 }:
 
-stdenv.mkDerivation {
+stdenvNoCC.mkDerivation {
   pname = "argos";
-  version = "unstable-2025-09-25";
+  version = "50";
 
   src = fetchFromGitHub {
     owner = "p-e-w";
     repo = "argos";
-    rev = "c0dc23880e52a2f78b7a5c35b5b3781d5b1366f7";
-    hash = "sha256-A/ugbKxnUJdoMN724ECtRm0QWwCVopmbltt+fUKBp7E=";
+    tag = "GNOME-50";
+    hash = "sha256-KwW4Hzp+0TqFU1ygPURNbbT+ZzQN7eocn2R4IJFmNZQ=";
   };
 
   installPhase = ''
@@ -24,7 +23,6 @@ stdenv.mkDerivation {
   passthru = {
     extensionUuid = "argos@pew.worldwidemann.com";
     extensionPortalSlug = "argos";
-    updateScript = unstableGitUpdater { };
   };
 
   meta = {
