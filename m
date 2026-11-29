From: "cakeforcat" <julia@cakeforcat.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions.argos: 50 -> 50-unstable-2026-10-19
Date: Sun, 29 Nov 2026 16:18:24 +0000
Message-ID: <595106.patch.b2e0863af801@nixpkgs.nixlore.dev>
In-Reply-To: <595106@nixpkgs.nixlore.dev>
References: <595106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595106/commits/b2e0863af801955c51ff8b78518e717d0174533b
X-GitHub-Login: cakeforcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome/extensions/argos/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/desktops/gnome/extensions/argos/default.nix b/pkgs/desktops/gnome/extensions/argos/default.nix
index e76e1b7fc90b..c863c1f9910f 100644
--- a/pkgs/desktops/gnome/extensions/argos/default.nix
+++ b/pkgs/desktops/gnome/extensions/argos/default.nix
@@ -2,17 +2,18 @@
   fetchFromGitHub,
   lib,
   stdenvNoCC,
+  unstableGitUpdater,
 }:
 
 stdenvNoCC.mkDerivation {
   pname = "argos";
-  version = "50";
+  version = "50-unstable-2026-10-19";
 
   src = fetchFromGitHub {
     owner = "p-e-w";
     repo = "argos";
-    tag = "GNOME-50";
-    hash = "sha256-KwW4Hzp+0TqFU1ygPURNbbT+ZzQN7eocn2R4IJFmNZQ=";
+    rev = "b479bdd5858655652897b91debaf927b56df8022";
+    hash = "sha256-ZwGzts6It6D6RLlkE2GD7YZneSo53B4L2wLxmXp9vGg=";
   };
 
   installPhase = ''
@@ -23,6 +24,9 @@ stdenvNoCC.mkDerivation {
   passthru = {
     extensionUuid = "argos@pew.worldwidemann.com";
     extensionPortalSlug = "argos";
+    updateScript = unstableGitUpdater {
+      tagPrefix = "GNOME-";
+    };
   };
 
   meta = {
