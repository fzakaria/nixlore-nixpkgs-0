From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openiscsi, targetcli-fb: fix `tests` eval
Date: Thu, 22 Oct 2026 19:47:57 +0000
Message-ID: <577511.patch.f1f56cef8eb9@nixpkgs.nixlore.dev>
In-Reply-To: <577511@nixpkgs.nixlore.dev>
References: <577511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577511/commits/f1f56cef8eb9e01b24a6f5f2e218ae6e76167332
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the chnage the eval in` master` fail as:

```
$ nix build --no-link -f. openiscsi.tests
error:
       … while evaluating the attribute 'iscsi-root'
         at pkgs/by-name/op/openiscsi/package.nix:64:43:
           63|
           64|   passthru.tests = { inherit (nixosTests) iscsi-root; };
             |                                           ^
           65|

       error: attribute 'iscsi-root' missing
       at pkgs/by-name/op/openiscsi/package.nix:64:43:
           63|
           64|   passthru.tests = { inherit (nixosTests) iscsi-root; };
             |                                           ^
           65|
```
---
 pkgs/by-name/op/openiscsi/package.nix    | 3 ---
 pkgs/by-name/ta/targetcli-fb/package.nix | 5 -----
 2 files changed, 8 deletions(-)

diff --git a/pkgs/by-name/op/openiscsi/package.nix b/pkgs/by-name/op/openiscsi/package.nix
index aeea94d24bd1..96aefed07884 100644
--- a/pkgs/by-name/op/openiscsi/package.nix
+++ b/pkgs/by-name/op/openiscsi/package.nix
@@ -12,7 +12,6 @@
   kmod,
   systemd,
   runtimeShell,
-  nixosTests,
   udevCheckHook,
 }:
 
@@ -61,8 +60,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   doInstallCheck = true;
 
-  passthru.tests = { inherit (nixosTests) iscsi-root; };
-
   meta = {
     description = "High performance, transport independent, multi-platform implementation of RFC3720";
     license = lib.licenses.gpl2Plus;
diff --git a/pkgs/by-name/ta/targetcli-fb/package.nix b/pkgs/by-name/ta/targetcli-fb/package.nix
index 10a78c8a3917..9f006bb3a3c8 100644
--- a/pkgs/by-name/ta/targetcli-fb/package.nix
+++ b/pkgs/by-name/ta/targetcli-fb/package.nix
@@ -2,7 +2,6 @@
   lib,
   python3Packages,
   fetchFromGitHub,
-  nixosTests,
   wrapGAppsNoGuiHook,
   gobject-introspection,
   glib,
@@ -42,10 +41,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     install -D targetclid.8 -t $out/share/man/man8/
   '';
 
-  passthru.tests = {
-    inherit (nixosTests) iscsi-root;
-  };
-
   meta = {
     description = "Command shell for managing the Linux LIO kernel target";
     homepage = "https://github.com/open-iscsi/targetcli-fb";
