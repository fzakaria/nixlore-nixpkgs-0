From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/22] darwin.shell_cmds: migrate to use darwin.sourceRelease
Date: Fri, 10 Apr 2026 00:12:57 +0000
Message-ID: <508474.patch.895f2f48cd19@nixpkgs.nixlore.dev>
In-Reply-To: <508474@nixpkgs.nixlore.dev>
References: <508474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508474/commits/895f2f48cd19167f5d86b76cade2e0dda5064802
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../darwin/by-name/sh/shell_cmds/package.nix       | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/darwin/by-name/sh/shell_cmds/package.nix b/pkgs/os-specific/darwin/by-name/sh/shell_cmds/package.nix
index c8a305b61baa..ba35d58c481f 100644
--- a/pkgs/os-specific/darwin/by-name/sh/shell_cmds/package.nix
+++ b/pkgs/os-specific/darwin/by-name/sh/shell_cmds/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  apple-sdk,
   bison,
   clang,
   libedit,
@@ -8,13 +7,22 @@
   libsbuf,
   libutil,
   libxo,
-  pkg-config,
   mkAppleDerivation,
+  pkg-config,
+  pkgs,
 }:
 
 let
+  f =
+    pkgs: prev:
+    if !pkgs.stdenv.hostPlatform.isDarwin || pkgs.stdenv.name == "bootstrap-stage0-stdenv-darwin" then
+      prev.darwin.sourceRelease
+    else
+      f pkgs.stdenv.__bootPackages pkgs;
+  bootstrapSourceRelease = f pkgs pkgs;
+  # TODO(reckenrode): Use `sourceRelease` after migration has been merged and all releases updated to the same version.
   # nohup requires vproc_priv.h from launchd
-  launchd = apple-sdk.sourceRelease "launchd";
+  launchd = bootstrapSourceRelease "launchd";
 in
 mkAppleDerivation {
   releaseName = "shell_cmds";
