From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kando: pin to nodejs_22
Date: Sun, 19 Oct 2025 19:52:23 +0000
Message-ID: <453598.patch.b0a8ca546473@nixpkgs.nixlore.dev>
In-Reply-To: <453598@nixpkgs.nixlore.dev>
References: <453598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453598/commits/b0a8ca54647309d2a16e6f13aca26765d83a4359
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kando/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ka/kando/package.nix b/pkgs/by-name/ka/kando/package.nix
index a9e0650f32fe..285f5bbd9e11 100644
--- a/pkgs/by-name/ka/kando/package.nix
+++ b/pkgs/by-name/ka/kando/package.nix
@@ -5,7 +5,7 @@
   fetchFromGitHub,
 
   electron,
-  nodejs,
+  nodejs_22,
 
   cmake,
   zip,
@@ -21,7 +21,10 @@
   wayland,
 }:
 
-buildNpmPackage rec {
+let
+  nodejs = nodejs_22; # NPM v11 included in nodejs_24 doesn't work with the current lockfile
+in
+buildNpmPackage.override { inherit nodejs; } rec {
   pname = "kando";
   version = "2.1.2";
 
