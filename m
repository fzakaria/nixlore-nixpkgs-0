From: "Gregor Burger" <burger.gregor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qtcreator: fix withPackages for more than one plugin
Date: Sun, 06 Dec 2026 14:28:47 +0000
Message-ID: <598326.patch.a39746c4a7ea@nixpkgs.nixlore.dev>
In-Reply-To: <598326@nixpkgs.nixlore.dev>
References: <598326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598326/commits/a39746c4a7ea6b65adfa76e49df3c723382b8405
X-GitHub-Login: gregorburger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Fable 5.2)
Co-Authored-By: Claude Fable 5.2 <noreply@anthropic.com>
---
 pkgs/by-name/qt/qtcreator/with-plugins.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/qt/qtcreator/with-plugins.nix b/pkgs/by-name/qt/qtcreator/with-plugins.nix
index 6aa7b5f7d76b..222447640a8b 100644
--- a/pkgs/by-name/qt/qtcreator/with-plugins.nix
+++ b/pkgs/by-name/qt/qtcreator/with-plugins.nix
@@ -6,9 +6,9 @@
 }:
 f:
 let
-  plugins_arg = builtins.foldl' (
-    acc: val: acc + "-pluginpath ${val.outPath}/lib/qtcreator/plugins/"
-  ) "" f;
+  plugins_arg = lib.concatMapStringsSep " " (
+    val: "-pluginpath ${val.outPath}/lib/qtcreator/plugins/"
+  ) f;
   qtcreator_runner = pkgs.writeShellScriptBin "qtcreator" ''
     exec ${lib.getExe qtcreator} ${plugins_arg} "$@"
   '';
