From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] libchamplain: Unmaintain
Date: Sat, 06 Sep 2025 17:34:29 +0000
Message-ID: <440720.patch.9cc6eebe6643@nixpkgs.nixlore.dev>
In-Reply-To: <440720@nixpkgs.nixlore.dev>
References: <440720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440720/commits/9cc6eebe6643b400afecb37ea7edace7e3c0643e
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only maintain libsoup3 based version.
Eval failure was breaking GNOME updates.

Also change the canonical attribute path for `updateScript` to the maintained variant.
---
 pkgs/by-name/li/libchamplain/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libchamplain/package.nix b/pkgs/by-name/li/libchamplain/package.nix
index a37ccdd95264..433c828b5182 100644
--- a/pkgs/by-name/li/libchamplain/package.nix
+++ b/pkgs/by-name/li/libchamplain/package.nix
@@ -69,7 +69,8 @@ stdenv.mkDerivation rec {
 
   passthru = {
     updateScript = gnome.updateScript {
-      packageName = pname;
+      packageName = "libchamplain";
+      attrPath = "libchamplain_libsoup3";
       versionPolicy = "odd-unstable";
     };
   };
@@ -88,7 +89,7 @@ stdenv.mkDerivation rec {
        OpenCycleMap, OpenAerialMap, and Maps for free.
     '';
 
-    teams = [
+    teams = lib.optionals withLibsoup3 [
       teams.gnome
       teams.pantheon
     ];
