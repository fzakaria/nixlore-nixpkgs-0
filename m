From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] treewide: Rename package murmur to mumble-server
Date: Fri, 20 Mar 2026 12:13:03 +0000
Message-ID: <501613.patch.f0b9024a3d4d@nixpkgs.nixlore.dev>
In-Reply-To: <501613@nixpkgs.nixlore.dev>
References: <501613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501613/commits/f0b9024a3d4d61f24b32ac395cd59d6f687577f0
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Murmur, the server component of Mumble, was renamed to "Mumble server" a
while ago. In order to follow that decision, rename the package, adjust
the reference in the NixOS murmur module and also add a package alias
for a short time of backwards compatibility.

The related NixOS module will be handled in another commit.

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 nixos/modules/services/networking/murmur.nix    | 2 +-
 pkgs/applications/networking/mumble/default.nix | 4 ++--
 pkgs/top-level/aliases.nix                      | 1 +
 pkgs/top-level/all-packages.nix                 | 4 ++--
 4 files changed, 6 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/networking/murmur.nix b/nixos/modules/services/networking/murmur.nix
index 8f72e3c52b84..edb41aa81fa0 100644
--- a/nixos/modules/services/networking/murmur.nix
+++ b/nixos/modules/services/networking/murmur.nix
@@ -145,7 +145,7 @@ in
         description = "Host to bind to. Defaults binding on all addresses.";
       };
 
-      package = lib.mkPackageOption pkgs "murmur" { };
+      package = lib.mkPackageOption pkgs "mumble-server" { };
 
       password = lib.mkOption {
         type = lib.types.str;
diff --git a/pkgs/applications/networking/mumble/default.nix b/pkgs/applications/networking/mumble/default.nix
index 5628ada5a507..0fecf5acca07 100644
--- a/pkgs/applications/networking/mumble/default.nix
+++ b/pkgs/applications/networking/mumble/default.nix
@@ -188,7 +188,7 @@ let
   server =
     source:
     generic {
-      type = "murmur";
+      type = "mumble-server";
 
       cmakeFlags = [
         "-D client=OFF"
@@ -230,6 +230,6 @@ let
 in
 {
   mumble = lib.recursiveUpdate (client source) { meta.mainProgram = "mumble"; };
-  murmur = lib.recursiveUpdate (server source) { meta.mainProgram = "mumble-server"; };
+  mumble-server = lib.recursiveUpdate (server source) { meta.mainProgram = "mumble-server"; };
   overlay = overlay source;
 }
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index dd59e64d9ef6..668eeb4c96e7 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1374,6 +1374,7 @@ mapAliases {
   mullvad-closest = throw "'mullvad-closest' has been removed as it was unmaintained. Consider using 'mullvad-compass' instead."; # Added 2026-01-13
   multipass = throw "multipass was dropped since it was unmaintained."; # Added 2025-11-29
   mumps_par = throw "'mumps_par' has been renamed to/replaced by 'mumps-mpi'"; # Converted to throw 2025-10-27
+  murmur = mumble-server;
   mustache-tcl = throw "'mustache-tcl' has been renamed to/replaced by 'tclPackages.mustache-tcl'"; # Converted to throw 2025-10-27
   mutt-with-sidebar = throw "'mutt-with-sidebar' has been renamed to/replaced by 'mutt'"; # Converted to throw 2025-10-27
   mutter46 = throw "'mutter46' has been removed, no longer used by Pantheon"; # Added 2026-01-24
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 30e09f146f38..53cdd779246a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10088,12 +10088,12 @@ with pkgs;
 
   mu-repo = python3Packages.callPackage ../applications/misc/mu-repo { };
 
-  murmur =
+  mumble-server =
     (callPackages ../applications/networking/mumble {
       avahi = avahi-compat;
       pulseSupport = config.pulseaudio or false;
       iceSupport = config.murmur.iceSupport or true;
-    }).murmur;
+    }).mumble-server;
 
   mumble =
     (callPackages ../applications/networking/mumble {
