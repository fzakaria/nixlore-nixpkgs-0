From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] podman: enable additional man page checks
Date: Fri, 29 Aug 2025 22:34:37 +0000
Message-ID: <438409.patch.f9a049cb1b4c@nixpkgs.nixlore.dev>
In-Reply-To: <438409@nixpkgs.nixlore.dev>
References: <438409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438409/commits/f9a049cb1b4c4d7ab5077c9035d3f36822448748
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`docs` target uses `man -l` to validate some issues with tables.
---
 pkgs/by-name/po/podman/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/po/podman/package.nix b/pkgs/by-name/po/podman/package.nix
index 34170da7994f..f644f0caafdb 100644
--- a/pkgs/by-name/po/podman/package.nix
+++ b/pkgs/by-name/po/podman/package.nix
@@ -35,6 +35,7 @@
   vfkit,
   versionCheckHook,
   writableTmpDirAsHomeHook,
+  man-db,
 }:
 let
   # do not add qemu to this wrapper, store paths get written to the podman vm config and break when GCed
@@ -102,6 +103,7 @@ buildGoModule rec {
   nativeBuildInputs = [
     pkg-config
     go-md2man
+    man-db
     installShellFiles
     makeWrapper
     python3
