From: "Marc Bornand" <dev.mbornand@systemb.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librewolf-unwrapped: 159.0-1 -> 159.0.1-1
Date: Thu, 05 Nov 2026 08:21:44 +0000
Message-ID: <583514.patch.23e6652c448e@nixpkgs.nixlore.dev>
In-Reply-To: <583514@nixpkgs.nixlore.dev>
References: <583514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583514/commits/23e6652c448ef77b64863968ddaec9497ecc35c6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Hythera
(cherry picked from commit 476575cdb430fa6befaf86b823533a146032dc66)
---
 pkgs/by-name/li/librewolf-unwrapped/librewolf.nix | 10 +++++++---
 pkgs/by-name/li/librewolf-unwrapped/package.nix   |  1 -
 pkgs/by-name/li/librewolf-unwrapped/src.json      | 10 +++++-----
 3 files changed, 12 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/li/librewolf-unwrapped/librewolf.nix b/pkgs/by-name/li/librewolf-unwrapped/librewolf.nix
index fb0157c4bc35..468f52ef4b33 100644
--- a/pkgs/by-name/li/librewolf-unwrapped/librewolf.nix
+++ b/pkgs/by-name/li/librewolf-unwrapped/librewolf.nix
@@ -11,8 +11,6 @@ rec {
 
   inherit (src) packageVersion firefox source;
 
-  extraPatches = [ "${source}/patches/pref-pane/pref-pane-small.patch" ];
-
   extraConfigureFlags = [
     "--with-unsigned-addon-scopes=app,system"
     "--disable-default-browser-agent"
@@ -31,6 +29,12 @@ rec {
 
   extraPostPatch = ''
     while read patch_name; do
+      # Assets (`librewolf.cfg`, `local-settings.js` and `policies.json) are being
+      # applied manually with `extraPrefsFiles` and `extraPoliciesFiles`.
+      if [ "$patch_name" = "patches/lw-dir.patch" ]; then
+        continue
+      fi
+
       echo "applying LibreWolf patch: $patch_name"
       patch -p1 < ${source}/$patch_name
     done <${source}/assets/patches.txt
@@ -86,7 +90,7 @@ rec {
 
   extraPassthru = {
     librewolf = {
-      inherit src extraPatches;
+      inherit src;
     };
     inherit extraPrefsFiles extraPoliciesFiles;
   };
diff --git a/pkgs/by-name/li/librewolf-unwrapped/package.nix b/pkgs/by-name/li/librewolf-unwrapped/package.nix
index cc65b6d50f34..8616031386ac 100644
--- a/pkgs/by-name/li/librewolf-unwrapped/package.nix
+++ b/pkgs/by-name/li/librewolf-unwrapped/package.nix
@@ -21,7 +21,6 @@ in
   inherit (librewolf-src)
     extraConfigureFlags
     extraPreConfigure
-    extraPatches
     extraPostPatch
     extraPassthru
     ;
diff --git a/pkgs/by-name/li/librewolf-unwrapped/src.json b/pkgs/by-name/li/librewolf-unwrapped/src.json
index 0d6df59db1b5..996af9e1677f 100644
--- a/pkgs/by-name/li/librewolf-unwrapped/src.json
+++ b/pkgs/by-name/li/librewolf-unwrapped/src.json
@@ -1,11 +1,11 @@
 {
-  "packageVersion": "159.0-1",
+  "packageVersion": "159.0.1-1",
   "source": {
-    "rev": "159.0-1",
-    "hash": "sha256-tU6Ibw7NjHMJK3i0taPj0BJHYnL1I+uze8dnzeHy9Ag="
+    "rev": "159.0.1-1",
+    "hash": "sha256-5SEkOGn671T8XHSqPv/jQXXqXwrXBeLOkoxkOkcadZY="
   },
   "firefox": {
-    "version": "159.0",
-    "hash": "sha512-ZpJB8/xnLYJA3cQVi2El5cJWa9ABOgqWo4dO4Xvw2bPZHIQuZTyzXqsJIYKc42YOnXlZALPDpUiM1gIPhaCqww=="
+    "version": "159.0.1",
+    "hash": "sha512-5zdcDBg2GyL6HS5v1fak/yCyLnCQpkvzLX73ntsKZJmDQ5uOboAQb+UbuWaZvdMJbJIf4ZjRtGAZOmbW2PInpA=="
   }
 }
