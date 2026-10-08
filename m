From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] caelestia-cli: remove redundant __structuredAttrs, use finalAttrs
Date: Thu, 08 Oct 2026 20:46:39 +0000
Message-ID: <571869.patch.1574948e8d98@nixpkgs.nixlore.dev>
In-Reply-To: <571869@nixpkgs.nixlore.dev>
References: <571869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571869/commits/1574948e8d98d683fbfc555fe0845555773426d0
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/caelestia-cli/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ca/caelestia-cli/package.nix b/pkgs/by-name/ca/caelestia-cli/package.nix
index 4b75723ab8fa..fa1810660d0c 100644
--- a/pkgs/by-name/ca/caelestia-cli/package.nix
+++ b/pkgs/by-name/ca/caelestia-cli/package.nix
@@ -17,15 +17,14 @@
   killall,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "caelestia-cli";
-  __structuredAttrs = true;
   version = "1.1.3";
 
   src = fetchFromGitHub {
     owner = "caelestia-dots";
     repo = "cli";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-71nGzEgBK7lZVjjKC9h1zmVlloZOmSlzn0Q4VoYo6gI=";
   };
 
@@ -64,10 +63,10 @@ python3.pkgs.buildPythonApplication rec {
     "--suffix"
     "PATH"
     ":"
-    "${lib.makeBinPath runtimeDeps}"
+    "${lib.makeBinPath finalAttrs.runtimeDeps}"
   ];
 
-  env.SETUPTOOLS_SCM_PRETEND_VERSION = version;
+  env.SETUPTOOLS_SCM_PRETEND_VERSION = finalAttrs.version;
 
   postPatch = ''
     substituteInPlace src/caelestia/subcommands/{shell.py,screenshot.py} \
@@ -89,4 +88,4 @@ python3.pkgs.buildPythonApplication rec {
     maintainers = with lib.maintainers; [ rachalaraj ];
     platforms = lib.platforms.linux;
   };
-}
+})
