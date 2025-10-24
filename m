From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ocamlPackages.magic-trace: fix platforms
Date: Fri, 24 Oct 2025 11:54:39 +0000
Message-ID: <455216.patch.1360493b853d@nixpkgs.nixlore.dev>
In-Reply-To: <455216@nixpkgs.nixlore.dev>
References: <455216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455216/commits/1360493b853d4df2cbddcc5834deebf3bed742be
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/magic-trace/default.nix         | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/ocaml-modules/magic-trace/default.nix b/pkgs/development/ocaml-modules/magic-trace/default.nix
index 8bf19a921081..4debd6a5994c 100644
--- a/pkgs/development/ocaml-modules/magic-trace/default.nix
+++ b/pkgs/development/ocaml-modules/magic-trace/default.nix
@@ -18,7 +18,7 @@
   zstandard ? null,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "magic-trace";
   version = "1.2.4";
 
@@ -27,13 +27,14 @@ buildDunePackage rec {
   src = fetchFromGitHub {
     owner = "janestreet";
     repo = "magic-trace";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-LkhnlOd5rI8cbOYbVqrkRJ2qTcRn3Zzl6GjQEdjBjVA=";
   };
 
   nativeBuildInputs = [
     ocaml-crunch
   ];
+
   buildInputs = [
     angstrom
     async
@@ -50,10 +51,12 @@ buildDunePackage rec {
     zstandard
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Collects and displays high-resolution traces of what a process is doing";
-    license = licenses.mit;
-    maintainers = [ maintainers.alizter ];
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.alizter ];
     homepage = "https://github.com/janestreet/magic-trace";
+    platforms = lib.platforms.linux;
+    mainProgram = "magic-trace";
   };
-}
+})
