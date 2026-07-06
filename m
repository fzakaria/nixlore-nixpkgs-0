From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/3]_google-drive-ocamlfuse:_0.7.32_=E2=86=92_0.9.0?=
Date: Mon, 06 Jul 2026 05:57:05 +0000
Message-ID: <538880.patch.ddf679831790@nixpkgs.nixlore.dev>
In-Reply-To: <538880@nixpkgs.nixlore.dev>
References: <538880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538880/commits/ddf679831790e97ce14e01496c4af5eef8203511
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../google-drive-ocamlfuse/default.nix        | 22 +++++++++++--------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/networking/google-drive-ocamlfuse/default.nix b/pkgs/applications/networking/google-drive-ocamlfuse/default.nix
index 48d683e14f21..4260630190a4 100644
--- a/pkgs/applications/networking/google-drive-ocamlfuse/default.nix
+++ b/pkgs/applications/networking/google-drive-ocamlfuse/default.nix
@@ -4,41 +4,45 @@
   buildDunePackage,
   fetchFromGitHub,
   extlib,
-  ocamlfuse,
+  fuse3,
   gapi-ocaml,
   ocaml_sqlite3,
+  otoml,
   tiny_httpd,
   ounit2,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "google-drive-ocamlfuse";
-  version = "0.7.32";
+  version = "0.9.0";
+
+  minimalOCamlVersion = "4.13";
 
   src = fetchFromGitHub {
     owner = "astrada";
     repo = "google-drive-ocamlfuse";
-    rev = "v${version}";
-    hash = "sha256-AWr1tcium70rXFKMTv6xcWxndOJua3UXG8Q04TN1Siw=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-nTZdE9F6ufQ/O/Ck6fzoK65uZ0ylMR6HkwKsBNRDjMs=";
   };
 
-  doCheck = lib.versionAtLeast ocaml.version "5";
+  doCheck = lib.versionAtLeast ocaml.version "4.14";
   checkInputs = [ ounit2 ];
 
   buildInputs = [
     extlib
-    ocamlfuse
+    fuse3
     gapi-ocaml
     ocaml_sqlite3
+    otoml
     tiny_httpd
   ];
 
   meta = {
-    inherit (src.meta) homepage;
+    homepage = "https://github.com/astrada/google-drive-ocamlfuse/";
     description = "FUSE-based file system backed by Google Drive, written in OCaml";
     license = lib.licenses.mit;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ obadz ];
     mainProgram = "google-drive-ocamlfuse";
   };
-}
+})
