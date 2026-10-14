From: =?utf-8?q?Th=C3=A9o_Zimmermann?= <theo.zimmermann@telecom-paris.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] rocqPackages.vsrocq-language-server: 2.4.3 -> 2.5.0
Date: Wed, 14 Oct 2026 08:44:58 +0000
Message-ID: <573940.patch.d23fc66615f9@nixpkgs.nixlore.dev>
In-Reply-To: <573940@nixpkgs.nixlore.dev>
References: <573940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573940/commits/d23fc66615f9a0b8df0196b5580689df687a7037
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rocq-modules/vsrocq-language-server/default.nix           | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/rocq-modules/vsrocq-language-server/default.nix b/pkgs/development/rocq-modules/vsrocq-language-server/default.nix
index c0499a3688c3..b5e9dc5da304 100644
--- a/pkgs/development/rocq-modules/vsrocq-language-server/default.nix
+++ b/pkgs/development/rocq-modules/vsrocq-language-server/default.nix
@@ -17,7 +17,7 @@ let
     in
     lib.switch rocq-core.rocq-version [
       # When updating the default version here, also update the VsRocq VS Code extension
-      (case (lib.versions.range "8.18" "9.1") "2.4.3")
+      (case (lib.versions.range "8.18" "9.3") "2.5.0")
     ] null;
   location = {
     domain = "github.com";
@@ -29,6 +29,7 @@ let
     release."2.3.3".sha256 = "sha256-wgn28wqWhZS4UOLUblkgXQISgLV+XdSIIEMx9uMT/ig=";
     release."2.3.4".sha256 = "sha256-v1hQjE8U1o2VYOlUjH0seIsNG+NrMNZ8ixt4bQNyGvI=";
     release."2.4.3".sha256 = "sha256-R/fpTiYZ9uvtKQcWD4jwUZPvUrcdvHc/wpoTrdkEQoQ=";
+    release."2.5.0".sha256 = "sha256-TJO5RLPqWETqYZ9qxWMVi787nFdyuI2yqK3lVZR65xI=";
     releaseRev = v: "v${v}";
 
     inherit location;
@@ -60,6 +61,7 @@ ocamlPackages.buildDunePackage {
     lsp
     sel
     ppx_optcomp
+    memprof-limits
   ]);
   preBuild = ''
     make dune-files
