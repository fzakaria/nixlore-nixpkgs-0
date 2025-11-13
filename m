From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ocamlPackages.mew_vi: small cleaning
Date: Thu, 13 Nov 2025 19:08:57 +0000
Message-ID: <461340.patch.444b16374f8e@nixpkgs.nixlore.dev>
In-Reply-To: <461340@nixpkgs.nixlore.dev>
References: <461340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461340/commits/444b16374f8e10101f2aa0465c599f62e816cb2c
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/mew_vi/default.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/ocaml-modules/mew_vi/default.nix b/pkgs/development/ocaml-modules/mew_vi/default.nix
index f5ae24e1c5df..0fbf8374cdd1 100644
--- a/pkgs/development/ocaml-modules/mew_vi/default.nix
+++ b/pkgs/development/ocaml-modules/mew_vi/default.nix
@@ -6,17 +6,15 @@
   react,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "mew_vi";
   version = "0.5.0";
 
-  useDune2 = true;
-
   src = fetchFromGitHub {
     owner = "kandu";
-    repo = pname;
-    rev = version;
-    sha256 = "0lihbf822k5zasl60w5mhwmdkljlq49c9saayrws7g4qc1j353r8";
+    repo = "mew_vi";
+    tag = finalAttrs.version;
+    hash = "sha256-KI8yZGCYvKN59krpxBLBVNLZKoe1cGCoVr9MIZBbMFI=";
   };
 
   propagatedBuildInputs = [
@@ -25,10 +23,10 @@ buildDunePackage rec {
   ];
 
   meta = {
-    inherit (src.meta) homepage;
+    homepage = "https://github.com/kandu/mew_vi";
     license = lib.licenses.mit;
     description = "Modal Editing Witch, VI interpreter";
     maintainers = [ lib.maintainers.vbgl ];
   };
 
-}
+})
