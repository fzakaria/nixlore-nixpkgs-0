From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/43] ocamlPackages.ocf_ppx: fix for OCaml 5.4
Date: Tue, 14 Oct 2025 04:44:26 +0000
Message-ID: <451864.patch.6f67b4d54dc6@nixpkgs.nixlore.dev>
In-Reply-To: <451864@nixpkgs.nixlore.dev>
References: <451864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451864/commits/6f67b4d54dc614cd10d76dadde302120691bf155
X-GitHub-Login: auscyber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ocf/ppx.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/ocf/ppx.nix b/pkgs/development/ocaml-modules/ocf/ppx.nix
index a01c36942ea9..891bde287a9d 100644
--- a/pkgs/development/ocaml-modules/ocf/ppx.nix
+++ b/pkgs/development/ocaml-modules/ocf/ppx.nix
@@ -1,4 +1,5 @@
 {
+  fetchpatch,
   buildDunePackage,
   ocf,
   ppxlib,
@@ -10,7 +11,14 @@ buildDunePackage {
 
   inherit (ocf) src version;
 
-  duneVersion = "3";
+  patches = [
+    # Support for ppxlib ≥ 0.37
+    (fetchpatch {
+      url = "https://framagit.org/zoggy/ocf/-/commit/38b1f6420e5c01b3ea6b2fed99b6b62e4c848dc0.patch";
+      hash = "sha256-GymTdK/dOYGianvNIKkl9OhBGW+4dX5TqAkQuEF5FmA=";
+      includes = [ "*.ml" ];
+    })
+  ];
 
   buildInputs = [
     ppxlib
