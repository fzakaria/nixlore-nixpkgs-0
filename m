From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] osqp: 0.6.3 -> 1.0.0
Date: Thu, 07 Aug 2025 08:05:44 +0000
Message-ID: <431680.patch.f2d448ac0e3a@nixpkgs.nixlore.dev>
In-Reply-To: <431680@nixpkgs.nixlore.dev>
References: <431680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431680/commits/f2d448ac0e3ac44dcc169034a68a8dc527039cb5
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/oxfordcontrol/osqp/compare/v0.6.3...v1.0.0
---
 pkgs/by-name/os/osqp/package.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/os/osqp/package.nix b/pkgs/by-name/os/osqp/package.nix
index da9ca6a4a140..230a3be5be3c 100644
--- a/pkgs/by-name/os/osqp/package.nix
+++ b/pkgs/by-name/os/osqp/package.nix
@@ -7,24 +7,16 @@
 
 stdenv.mkDerivation rec {
   pname = "osqp";
-  version = "0.6.3";
+  version = "1.0.0";
 
   src = fetchFromGitHub {
     owner = "oxfordcontrol";
     repo = "osqp";
     tag = "v${version}";
-    hash = "sha256-enkK5EFyAeLaUnHNYS3oq43HsHY5IuSLgsYP0k/GW8c=";
+    hash = "sha256-BOAytzJzHcggncQzeDrXwJOq8B3doWERJ6CKIVg1yJY=";
     fetchSubmodules = true;
   };
 
-  # ref https://github.com/osqp/osqp/pull/481
-  # but this patch does not apply directly on v0.6.3
-  postPatch = ''
-    substituteInPlace CMakeLists.txt --replace-fail \
-      "$<INSTALL_PREFIX>/\''${CMAKE_INSTALL_INCLUDEDIR}" \
-      "\''${CMAKE_INSTALL_FULL_INCLUDEDIR}"
-  '';
-
   nativeBuildInputs = [ cmake ];
 
   meta = with lib; {
