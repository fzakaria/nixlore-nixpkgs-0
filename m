From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.nonstd: remove at 0.0.3
Date: Mon, 10 Nov 2025 04:48:33 +0000
Message-ID: <460251.patch.cedb6d8cac37@nixpkgs.nixlore.dev>
In-Reply-To: <460251@nixpkgs.nixlore.dev>
References: <460251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460251/commits/cedb6d8cac37d7a99ae006e8e7f42c3d4c524959
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/nonstd/default.nix          | 30 -------------------
 pkgs/top-level/ocaml-packages.nix             |  2 --
 2 files changed, 32 deletions(-)
 delete mode 100644 pkgs/development/ocaml-modules/nonstd/default.nix

diff --git a/pkgs/development/ocaml-modules/nonstd/default.nix b/pkgs/development/ocaml-modules/nonstd/default.nix
deleted file mode 100644
index 32baf666f8b1..000000000000
--- a/pkgs/development/ocaml-modules/nonstd/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  lib,
-  fetchzip,
-  buildDunePackage,
-  ocaml,
-}:
-
-buildDunePackage rec {
-  pname = "nonstd";
-  version = "0.0.3";
-
-  minimalOCamlVersion = "4.02";
-
-  src = fetchzip {
-    url = "https://bitbucket.org/smondet/${pname}/get/${pname}.${version}.tar.gz";
-    sha256 = "0ccjwcriwm8fv29ij1cnbc9win054kb6pfga3ygzdbjpjb778j46";
-  };
-
-  duneVersion = if lib.versionAtLeast ocaml.version "4.12" then "2" else "1";
-  postPatch = lib.optionalString (duneVersion != "1") "dune upgrade";
-  doCheck = true;
-
-  meta = with lib; {
-    homepage = "https://bitbucket.org/smondet/nonstd";
-    description = "Non-standard mini-library";
-    license = licenses.isc;
-    maintainers = [ maintainers.alexfmpe ];
-    broken = lib.versionAtLeast ocaml.version "5.0";
-  };
-}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 0eca813cb084..12fff6c42b44 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1356,8 +1356,6 @@ let
 
         ninja_utils = callPackage ../development/ocaml-modules/ninja_utils { };
 
-        nonstd = callPackage ../development/ocaml-modules/nonstd { };
-
         note = callPackage ../development/ocaml-modules/note { };
 
         nottui = callPackage ../development/ocaml-modules/lwd/nottui.nix { };
