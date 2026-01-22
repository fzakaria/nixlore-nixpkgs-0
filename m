From: "kiara" <kiara@procolix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-bisect: 0.4.1 -> 0.4.2
Date: Thu, 22 Jan 2026 15:41:34 +0000
Message-ID: <482718.patch.7d8845eb058e@nixpkgs.nixlore.dev>
In-Reply-To: <482718@nixpkgs.nixlore.dev>
References: <482718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482718/commits/7d8845eb058e6031dd88f2e8efbb36b02cd1b30f
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switches out `nix-bisect` to a [fork](https://github.com/lheckemann/nix-bisect/compare/master...KiaraGrouwstra:nix-bisect:v0.4.2) that notably [adds](https://github.com/KiaraGrouwstra/nix-bisect/releases/tag/v0.4.2) support for bisecting flake-based builds.
---
 pkgs/by-name/ni/nix-bisect/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ni/nix-bisect/package.nix b/pkgs/by-name/ni/nix-bisect/package.nix
index d05997d30c46..03fbbae000ec 100644
--- a/pkgs/by-name/ni/nix-bisect/package.nix
+++ b/pkgs/by-name/ni/nix-bisect/package.nix
@@ -6,17 +6,17 @@
 
 let
   pname = "nix-bisect";
-  version = "0.4.1-unstable-2024-04-19";
+  version = "0.4.2";
 in
 python3.pkgs.buildPythonApplication {
   inherit pname version;
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "timokau";
+    owner = "KiaraGrouwstra";
     repo = "nix-bisect";
-    rev = "4f26082fec0817acbfa8cc6ca4c25caaf77ddcd2";
-    hash = "sha256-zyeE1jYo/9NEG8fB4gQBAR01siP4tyLvjjHN1yUS4Ug=";
+    tag = "v${version}";
+    hash = "sha256-JHywmX6Bp24OXCDRYuM0PEgVNPFRwYsge198u9e+lQs=";
   };
 
   build-system = with python3.pkgs; [ setuptools ];
@@ -33,7 +33,8 @@ python3.pkgs.buildPythonApplication {
 
   meta = {
     description = "Bisect nix builds";
-    homepage = "https://github.com/timokau/nix-bisect";
+    homepage = "https://github.com/KiaraGrouwstra/nix-bisect";
     license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kiara ];
   };
 }
