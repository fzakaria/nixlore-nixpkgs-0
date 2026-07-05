From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] subcat: 1.4.0-unstable-2025-05-13 -> 1.6.0-unstable-2026-06-28
Date: Sun, 05 Jul 2026 08:59:15 +0000
Message-ID: <538610.patch.fa18ee566a14@nixpkgs.nixlore.dev>
In-Reply-To: <538610@nixpkgs.nixlore.dev>
References: <538610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538610/commits/fa18ee566a14d7b4ba2e73b1d567900733b7fc7c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/subcat/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/su/subcat/package.nix b/pkgs/by-name/su/subcat/package.nix
index ccc7a8c00338..ed45fe752c85 100644
--- a/pkgs/by-name/su/subcat/package.nix
+++ b/pkgs/by-name/su/subcat/package.nix
@@ -6,21 +6,26 @@
 
 python3.pkgs.buildPythonApplication {
   pname = "subcat";
-  version = "1.4.0-unstable-2025-05-13";
+  version = "1.6.0-unstable-2026-06-28";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "duty1g";
     repo = "subcat";
-    rev = "1b3d015b064f244bfbc05114e4d30ab17861fb46";
-    hash = "sha256-Jft+3ZM9+luvRwO/pL3iTYkz+322TQ/HTD38MttJjQU=";
+    # https://github.com/duty1g/subcat/issues/10
+    rev = "19535a896f60573a234d5b266d08cc6e78d8a525";
+    hash = "sha256-E6gK5CHuFyu3GPyofHErlu92RAgl6jBPfWbTTX3aNtA=";
   };
 
   build-system = with python3.pkgs; [ setuptools ];
 
   dependencies = with python3.pkgs; [
+    aiohttp
+    dnspython
+    playwright
     pyyaml
     requests
+    rich
     urllib3
   ];
 
