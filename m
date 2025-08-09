From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocamlPackages: 19 -> 21.0
Date: Sat, 09 Aug 2025 17:05:06 +0000
Message-ID: <432308.patch.442dfb9fbd9c@nixpkgs.nixlore.dev>
In-Reply-To: <432308@nixpkgs.nixlore.dev>
References: <432308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432308/commits/442dfb9fbd9c866097125e1f1f9a8d7a853fdb65
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Supports ocaml 5.3 now.

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../ocaml-modules/stdcompat/default.nix       | 40 +++++++++----------
 1 file changed, 19 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/ocaml-modules/stdcompat/default.nix b/pkgs/development/ocaml-modules/stdcompat/default.nix
index dd1a26e1ebac..a06a05bbf3cd 100644
--- a/pkgs/development/ocaml-modules/stdcompat/default.nix
+++ b/pkgs/development/ocaml-modules/stdcompat/default.nix
@@ -2,30 +2,28 @@
   buildDunePackage,
   ocaml,
   lib,
-  fetchurl,
+  fetchFromGitHub,
 }:
 
-lib.throwIf (lib.versionAtLeast ocaml.version "5.2")
-  "stdcompat is not available for OCaml ${ocaml.version}"
+buildDunePackage rec {
+  pname = "stdcompat";
+  version = "21.0";
 
-  buildDunePackage
-  rec {
-    pname = "stdcompat";
-    version = "19";
+  minimalOCamlVersion = "4.06";
 
-    minimalOCamlVersion = "4.06";
+  src = fetchFromGitHub {
+    owner = "ocamllibs";
+    repo = "stdcompat";
+    tag = version;
+    hash = "sha256-Ks8m2QicIEohSADiMeijCz0WTPsTSgPifrGTn7FVcV0=";
+  };
 
-    src = fetchurl {
-      url = "https://github.com/thierry-martinez/stdcompat/releases/download/v${version}/stdcompat-${version}.tar.gz";
-      sha256 = "sha256-DKQGd4nnIN6SPls6hcA/2Jvc7ivYNpeMU6rYsVc1ClU=";
-    };
+  # Otherwise ./configure script will run and create files conflicting with dune.
+  dontConfigure = true;
 
-    # Otherwise ./configure script will run and create files conflicting with dune.
-    dontConfigure = true;
-
-    meta = {
-      homepage = "https://github.com/thierry-martinez/stdcompat";
-      license = lib.licenses.bsd2;
-      maintainers = [ lib.maintainers.vbgl ];
-    };
-  }
+  meta = {
+    homepage = "https://github.com/thierry-martinez/stdcompat";
+    license = lib.licenses.bsd2;
+    maintainers = [ lib.maintainers.vbgl ];
+  };
+}
