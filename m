From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ocamlPackages.landmarks-ppx: disable tests for OCaml < 5.1
Date: Wed, 07 Jan 2026 06:00:40 +0000
Message-ID: <477642.patch.3db8656e35cb@nixpkgs.nixlore.dev>
In-Reply-To: <477642@nixpkgs.nixlore.dev>
References: <477642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477642/commits/3db8656e35cbaee20d75556fde4b925016dcc494
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/landmarks-ppx/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/landmarks-ppx/default.nix b/pkgs/development/ocaml-modules/landmarks-ppx/default.nix
index 724d8c10c73e..4d70169e2c4f 100644
--- a/pkgs/development/ocaml-modules/landmarks-ppx/default.nix
+++ b/pkgs/development/ocaml-modules/landmarks-ppx/default.nix
@@ -8,14 +8,13 @@
 
 buildDunePackage {
   pname = "landmarks-ppx";
-  minimalOCamlVersion = "4.08";
 
   inherit (landmarks) src version;
 
   buildInputs = [ ppxlib ];
   propagatedBuildInputs = [ landmarks ];
 
-  doCheck = lib.versionAtLeast ocaml.version "4.08" && lib.versionOlder ocaml.version "5.0";
+  doCheck = lib.versionAtLeast ocaml.version "5.1";
 
   meta = landmarks.meta // {
     description = "Preprocessor instrumenting code using the landmarks library";
