From: "kilisei" <git@kilisei.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spotdl: 4.2.11 -> 4.4.1
Date: Thu, 07 Aug 2025 05:14:07 +0000
Message-ID: <431653.patch.06d2b30b66d3@nixpkgs.nixlore.dev>
In-Reply-To: <431653@nixpkgs.nixlore.dev>
References: <431653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431653/commits/06d2b30b66d36ab53ff4ef65bee3a733883dd4ea
X-GitHub-Login: kilisei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spotdl/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sp/spotdl/package.nix b/pkgs/by-name/sp/spotdl/package.nix
index c57a2f03fdbf..1f7d55b984e6 100644
--- a/pkgs/by-name/sp/spotdl/package.nix
+++ b/pkgs/by-name/sp/spotdl/package.nix
@@ -7,17 +7,20 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "spotdl";
-  version = "4.2.11";
+  version = "4.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "spotDL";
     repo = "spotify-downloader";
     tag = "v${version}";
-    hash = "sha256-9PlqnpUlV5b8g+lctGjVL1Xgf25SS5xqkDaa1bSlxpk=";
+    hash = "sha256-/ISxVYU+rfsgtS01E4wFNKztahT+0kadscB6SrZeUPE=";
   };
 
-  build-system = with python3.pkgs; [ poetry-core ];
+  build-system = with python3.pkgs; [
+    poetry-core
+    hatchling
+  ];
 
   pythonRelaxDeps = true;
 
