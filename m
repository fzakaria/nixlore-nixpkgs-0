From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freecad: restore pythonpath patch
Date: Wed, 30 Sep 2026 13:44:03 +0000
Message-ID: <568667.patch.c1c2946c3afe@nixpkgs.nixlore.dev>
In-Reply-To: <568667@nixpkgs.nixlore.dev>
References: <568667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568667/commits/c1c2946c3afe31a8efb1415b91a4c944ddbe861e
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

accidentally dropped in #568610
---
 pkgs/by-name/fr/freecad/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
index 712f3037a287..b819b8237ecf 100644
--- a/pkgs/by-name/fr/freecad/package.nix
+++ b/pkgs/by-name/fr/freecad/package.nix
@@ -105,6 +105,8 @@ freecad-utils.makeCustomizable (
     ]
     ++ pythonDeps;
 
+    patches = [ ./0001-NIXOS-don-t-ignore-PYTHONPATH.patch ];
+
     postPatch = ''
       substituteInPlace src/Mod/Fem/femmesh/gmshtools.py \
         --replace-fail 'self.gmsh_bin = ""' 'self.gmsh_bin = "${lib.getExe gmsh}"'
