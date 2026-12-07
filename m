From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minizign: 0.1.14 -> 0.2.1
Date: Mon, 07 Dec 2026 21:50:50 +0000
Message-ID: <598958.patch.7ac2bd0eb72e@nixpkgs.nixlore.dev>
In-Reply-To: <598958@nixpkgs.nixlore.dev>
References: <598958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598958/commits/7ac2bd0eb72e176bc183b7dc26704952a745c834
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also add passthru.updateScript, the file has two hashes (src and zigDeps) so the r-ryantm bot could not update it.

Assisted-by: Claude Code
---
 pkgs/by-name/mi/minizign/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/minizign/package.nix b/pkgs/by-name/mi/minizign/package.nix
index 8516f04ead5f..0b7892c2d016 100644
--- a/pkgs/by-name/mi/minizign/package.nix
+++ b/pkgs/by-name/mi/minizign/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   zig_0_17,
   versionCheckHook,
+  nix-update-script,
 }:
 
 let
@@ -11,19 +12,19 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "minizign";
-  version = "0.1.14";
+  version = "0.2.1";
 
   src = fetchFromGitHub {
     owner = "jedisct1";
     repo = "zig-minisign";
     tag = finalAttrs.version;
-    hash = "sha256-th5jVLbGDfTJcciNevBZ+/w3Et3OW+puGHu9NexCsQs=";
+    hash = "sha256-k9kzo1khc/Nl2OQ//lG93Ez2iytxPcsPCmUadF7tGis=";
   };
 
   zigDeps = zig.fetchDeps {
     inherit (finalAttrs) src pname version;
     fetchAll = true;
-    hash = "sha256-DxNZw68RIExGcWFmL6Q/ks67dSQQSdKo5P4U9sPZfZg=";
+    hash = "sha256-+Ioz7Hvc9Kiim0WGg1yPwj92z40SQQXemCpkmnHgymQ=";
   };
 
   postConfigure = ''
@@ -37,6 +38,8 @@ stdenv.mkDerivation (finalAttrs: {
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Minisign reimplemented in Zig";
     homepage = "https://github.com/jedisct1/zig-minisign";
