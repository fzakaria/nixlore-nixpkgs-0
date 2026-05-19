From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sploitscan: 0.12.0 -> 0.14.1
Date: Tue, 19 May 2026 21:05:31 +0000
Message-ID: <522068.patch.708417b7ecb8@nixpkgs.nixlore.dev>
In-Reply-To: <522068@nixpkgs.nixlore.dev>
References: <522068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522068/commits/708417b7ecb8f3dd0be4842dbe9a53700877a279
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/xaitax/SploitScan/releases/tag/v.0.14.1
---
 pkgs/by-name/sp/sploitscan/package.nix | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/sp/sploitscan/package.nix b/pkgs/by-name/sp/sploitscan/package.nix
index 5ec1f8b3b9c9..981ff04c8234 100644
--- a/pkgs/by-name/sp/sploitscan/package.nix
+++ b/pkgs/by-name/sp/sploitscan/package.nix
@@ -6,26 +6,23 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "sploitscan";
-  version = "0.12.0";
+  version = "0.14.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "xaitax";
     repo = "SploitScan";
     tag = "v.${finalAttrs.version}";
-    hash = "sha256-5aSEHZKTmkO/KcklMUEt2q8hqPc8XiT5QUU1YY3wmBw=";
+    hash = "sha256-TVxwgYUyFF+W1rMzGffii/vBo3GXCNO5SxuVcYyUgxA=";
   };
 
-  pythonRelaxDeps = [
-    "openai"
-    "requests"
-  ];
+  pythonRelaxDeps = true;
 
-  build-system = with python3.pkgs; [
-    setuptools
-  ];
+  build-system = with python3.pkgs; [ setuptools ];
 
   dependencies = with python3.pkgs; [
+    gitpython
+    google-genai
     jinja2
     openai
     requests
