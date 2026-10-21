From: "Manuel Hutter" <manuel@hutter.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] instawow: 7.0.0.post1 -> 7.2.4
Date: Wed, 21 Oct 2026 11:58:28 +0000
Message-ID: <576804.patch.6c90fba760f7@nixpkgs.nixlore.dev>
In-Reply-To: <576804@nixpkgs.nixlore.dev>
References: <576804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576804/commits/6c90fba760f78c79ba5bbf1c6f437816c003c810
X-GitHub-Login: mhutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Manuel Hutter <manuel@hutter.io>
---
 pkgs/by-name/in/instawow/package.nix | 24 +++++++++++++++++++-----
 1 file changed, 19 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/in/instawow/package.nix b/pkgs/by-name/in/instawow/package.nix
index ad8daa18c329..ca60444cc053 100644
--- a/pkgs/by-name/in/instawow/package.nix
+++ b/pkgs/by-name/in/instawow/package.nix
@@ -7,21 +7,36 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "instawow";
-  version = "7.0.0.post1";
+  version = "7.2.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "layday";
     repo = "instawow";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-z7O3BHi0OECHSJF6v1ran5ALWe9PU4DxPijuN7yQJ+Q=";
+    hash = "sha256-nac3BWRvU0UKjNvwPAyklzRKkwtriony6cPns6tqyVk=";
   };
 
+  # No .git dir available in nix build
+  postPatch = ''
+    cat >> pyproject.toml <<EOF
+
+    [tool.versioningit]
+    default-version = "${finalAttrs.version}"
+    EOF
+  '';
+
+  # The versions available in nixpkgs don't match the ones requested exactly.
+  pythonRelaxDeps = [
+    "aiohttp"
+    "rapidfuzz"
+  ];
+
   extras = [ ]; # Disable GUI, most dependencies are not packaged.
 
   nativeBuildInputs = with python3.pkgs; [
     hatchling
-    hatch-vcs
+    versioningit
   ];
   propagatedBuildInputs =
     with python3.pkgs;
@@ -32,15 +47,14 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
       cattrs
       click
       diskcache
-      iso8601
       loguru
-      multidict
       packaging
       pluggy
       prompt-toolkit
       rapidfuzz
       truststore
       typing-extensions
+      wcwidth
       yarl
     ]
     ++ plugins;
