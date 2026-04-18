From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/44] darwin.shell_cmds: remove source release bootstrap workaround
Date: Sat, 18 Apr 2026 19:01:56 +0000
Message-ID: <511211.patch.6c1dd21a49c7@nixpkgs.nixlore.dev>
In-Reply-To: <511211@nixpkgs.nixlore.dev>
References: <511211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511211/commits/6c1dd21a49c791eb59f6a87ad4415d9f98d582ff
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../darwin/by-name/sh/shell_cmds/package.nix     | 16 ++--------------
 1 file changed, 2 insertions(+), 14 deletions(-)

diff --git a/pkgs/os-specific/darwin/by-name/sh/shell_cmds/package.nix b/pkgs/os-specific/darwin/by-name/sh/shell_cmds/package.nix
index 4fc44ef8dcfc..88f7885ce814 100644
--- a/pkgs/os-specific/darwin/by-name/sh/shell_cmds/package.nix
+++ b/pkgs/os-specific/darwin/by-name/sh/shell_cmds/package.nix
@@ -9,24 +9,12 @@
   libxo,
   mkAppleDerivation,
   pkg-config,
-  pkgs,
+  sourceRelease,
 }:
 
 let
-  f =
-    pkgs: prev:
-    if
-      !pkgs.stdenv.hostPlatform.isDarwin
-      || pkgs.stdenv.name == "bootstrap-stage0-stdenv-darwin"
-      || !(pkgs.stdenv ? __bootPackages)
-    then
-      prev.darwin.sourceRelease
-    else
-      f pkgs.stdenv.__bootPackages pkgs;
-  bootstrapSourceRelease = f pkgs pkgs;
-  # TODO(reckenrode): Use `sourceRelease` after migration has been merged and all releases updated to the same version.
   # nohup requires vproc_priv.h from launchd
-  launchd = bootstrapSourceRelease "launchd";
+  launchd = sourceRelease "launchd";
 in
 mkAppleDerivation {
   releaseName = "shell_cmds";
