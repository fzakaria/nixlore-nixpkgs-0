From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freecad: temporarily remove broken py-slvs
Date: Wed, 01 Oct 2025 08:40:11 +0000
Message-ID: <447676.patch.3ec5af892cfa@nixpkgs.nixlore.dev>
In-Reply-To: <447676@nixpkgs.nixlore.dev>
References: <447676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447676/commits/3ec5af892cfa1c2a15e2192cfec48f786f8c9bbe
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

py-slvs is broken on staging-next due to cmake 4.
It is only required for some plugins in freecad.
The plugin system needs to be reworked, ideally
splitting freecad into a core package and wrapper,
so that python library additions will no longer
rebuild the core package. For now, removing py-slvs
is a bandaid fix.
---
 pkgs/by-name/fr/freecad/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
index 49fa3eb7c0d6..23323780e849 100644
--- a/pkgs/by-name/fr/freecad/package.nix
+++ b/pkgs/by-name/fr/freecad/package.nix
@@ -43,7 +43,6 @@ let
     opencamlib
     pivy
     ply # for openSCAD file support
-    py-slvs
     pybind11
     pycollada
     pyside6
