From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cwltool: fix build failure
Date: Thu, 09 Oct 2025 15:20:34 +0000
Message-ID: <450341.patch.d33ac554d1f1@nixpkgs.nixlore.dev>
In-Reply-To: <450341@nixpkgs.nixlore.dev>
References: <450341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450341/commits/d33ac554d1f1c9f9229580da10e165591032b64d
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cw/cwltool/package.nix | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cw/cwltool/package.nix b/pkgs/by-name/cw/cwltool/package.nix
index df62af94dcd7..db203ff7eb7b 100644
--- a/pkgs/by-name/cw/cwltool/package.nix
+++ b/pkgs/by-name/cw/cwltool/package.nix
@@ -18,6 +18,15 @@ let
         };
         doCheck = false;
       });
+      # Pin setuptools_scm to a 8.x release compatible with pyproject requirements
+      setuptools_scm = prev.setuptools_scm.overridePythonAttrs (old: rec {
+        version = "8.1.0";
+        src = old.src.override {
+          inherit version;
+          # Replace this hash with the real sha256 from the sdist
+          hash = "sha256-Qt6htldxy6k7elFdZaZdgkblYHaKZrkQalksjn8myKc=";
+        };
+      });
     };
   };
 in
@@ -46,10 +55,14 @@ py.pkgs.buildPythonApplication rec {
 
   build-system = with py.pkgs; [
     setuptools
-    setuptools-scm
+    setuptools_scm
   ];
 
-  nativeBuildInputs = [ git ];
+  nativeBuildInputs = [
+    git
+    setuptools_scm
+    tomli
+  ];
 
   dependencies = with py.pkgs; [
     argcomplete
