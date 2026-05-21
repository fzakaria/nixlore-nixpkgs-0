From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wlr-layout-ui: 1.6.16 -> 2.0.0
Date: Thu, 21 May 2026 10:37:17 +0000
Message-ID: <522610.patch.680e579db109@nixpkgs.nixlore.dev>
In-Reply-To: <522610@nixpkgs.nixlore.dev>
References: <522610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522610/commits/680e579db109cc3be0e22b9b52293afcb46259fe
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wl/wlr-layout-ui/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wl/wlr-layout-ui/package.nix b/pkgs/by-name/wl/wlr-layout-ui/package.nix
index ad243d25fdf3..2bb9f029da78 100644
--- a/pkgs/by-name/wl/wlr-layout-ui/package.nix
+++ b/pkgs/by-name/wl/wlr-layout-ui/package.nix
@@ -6,24 +6,25 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "wlr-layout-ui";
-  version = "1.6.16";
+  version = "2.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fdev31";
     repo = "wlr-layout-ui";
     tag = finalAttrs.version;
-    hash = "sha256-CghOj5fQnuHd6PMeLOX4NKdVw7+pueZXahzYcAMwNOA=";
+    hash = "sha256-vniBlKWxDjcHQTgvqaMHKTyCVDVqbD5VCvNPTgUp00w=";
   };
 
   nativeBuildInputs = [
-    python3.pkgs.poetry-core
+    python3.pkgs.hatchling
   ];
 
   propagatedBuildInputs = with python3.pkgs; [
     pyglet
     tomli
     tomli-w
+    jeepney
   ];
 
   postInstall = ''
