From: "Leonard-Orlando Jonathan Menzel" <leonard-orlando.jonathan.menzel@stud.th-luebeck.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] passes: hardcode python path to fix crosscompiling
Date: Wed, 18 Feb 2026 13:17:31 +0000
Message-ID: <491759.patch.ffd77e0d0629@nixpkgs.nixlore.dev>
In-Reply-To: <491759@nixpkgs.nixlore.dev>
References: <491759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491759/commits/ffd77e0d062943e4470b3a902163ada4c17a74cc
X-GitHub-Login: lomenzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/passes/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pa/passes/package.nix b/pkgs/by-name/pa/passes/package.nix
index 922af25898a3..51e4d1b9f536 100644
--- a/pkgs/by-name/pa/passes/package.nix
+++ b/pkgs/by-name/pa/passes/package.nix
@@ -30,6 +30,11 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     substituteInPlace src/model/meson.build \
       --replace-fail /app/lib ${lib.getLib libzint}/lib
+
+    substituteInPlace ./src/meson.build \
+      --replace-fail "conf.set('PYTHON', python.find_installation('python3').full_path())" "conf.set('PYTHON', '${
+        lib.getExe (python3.withPackages (pp: [ pp.pygobject3 ]))
+      }')"
   '';
 
   strictDeps = true;
@@ -42,7 +47,6 @@ stdenv.mkDerivation (finalAttrs: {
     meson
     ninja
     pkg-config
-    (python3.withPackages (pp: [ pp.pygobject3 ]))
     wrapGAppsHook4
   ];
 
