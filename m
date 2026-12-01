From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] python3Packages.matplotlib-venn: set MPLBACKEND=Agg, unbreak on darwin
Date: Tue, 01 Dec 2026 08:58:16 +0000
Message-ID: <596021.patch.8e7e0657c7a1@nixpkgs.nixlore.dev>
In-Reply-To: <596021@nixpkgs.nixlore.dev>
References: <596021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596021/commits/8e7e0657c7a10ca9d6304a3391e670756a72739a
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Crush:copilot/gemini-4-neon
---
 pkgs/development/python-modules/matplotlib-venn/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/matplotlib-venn/default.nix b/pkgs/development/python-modules/matplotlib-venn/default.nix
index 6f00a69f3196..ee69972e3644 100644
--- a/pkgs/development/python-modules/matplotlib-venn/default.nix
+++ b/pkgs/development/python-modules/matplotlib-venn/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   fetchPypi,
   buildPythonPackage,
   setuptools,
@@ -38,12 +37,14 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
+  # Avoid probing GUI backends in headless sandbox
+  env.MPLBACKEND = "Agg";
+
   meta = {
     description = "Functions for plotting area-proportional two- and three-way Venn diagrams in matplotlib";
     homepage = "https://github.com/konstantint/matplotlib-venn";
     changelog = "https://github.com/konstantint/matplotlib-venn/releases/tag/${version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ moraxyc ];
-    broken = stdenv.hostPlatform.isDarwin; # https://github.com/konstantint/matplotlib-venn/issues/87
   };
 }
