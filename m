From: "Daniel Laing" <daniel@daniellaing.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calibre-web: fix build by relaxing `unidecode` dependency
Date: Tue, 29 Jul 2025 10:50:56 +0000
Message-ID: <429318.patch.525c887fbc66@nixpkgs.nixlore.dev>
In-Reply-To: <429318@nixpkgs.nixlore.dev>
References: <429318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429318/commits/525c887fbc66432d698683dcdfa5940f61a75f60
X-GitHub-Login: daniellaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/calibre-web/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/calibre-web/package.nix b/pkgs/by-name/ca/calibre-web/package.nix
index c89c1a3307d3..a11ab1aeacf9 100644
--- a/pkgs/by-name/ca/calibre-web/package.nix
+++ b/pkgs/by-name/ca/calibre-web/package.nix
@@ -6,7 +6,6 @@
   nixosTests,
   python3Packages,
 }:
-
 python3Packages.buildPythonApplication rec {
   pname = "calibre-web";
   version = "0.6.24";
@@ -134,6 +133,7 @@ python3Packages.buildPythonApplication rec {
     "pypdf"
     "regex"
     "tornado"
+    "unidecode"
   ];
 
   nativeCheckInputs = lib.flatten (lib.attrValues optional-dependencies);
