From: "mana-byte" <manaikilaut@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] sbclPackages.cl-electron: init at 20260307-git
Date: Tue, 17 Feb 2026 11:38:37 +0000
Message-ID: <491363.patch.8d25a5b00320@nixpkgs.nixlore.dev>
In-Reply-To: <491363@nixpkgs.nixlore.dev>
References: <491363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491363/commits/8d25a5b003201e15cf0c0858035b0bcc9232764b
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lisp-modules/packages.nix | 44 ++++++++++++++++++++++
 1 file changed, 44 insertions(+)

diff --git a/pkgs/development/lisp-modules/packages.nix b/pkgs/development/lisp-modules/packages.nix
index 90da07f60c9f..db96644ea9d3 100644
--- a/pkgs/development/lisp-modules/packages.nix
+++ b/pkgs/development/lisp-modules/packages.nix
@@ -201,6 +201,50 @@ let
         ];
       };
 
+      cl-electron = build-asdf-system rec {
+        pname = "cl-electron";
+        version = "20260307-git";
+        src = pkgs.fetchFromGitHub {
+          owner = "atlas-engineer";
+          repo = "cl-electron";
+          rev = "0a334b580df371f42353ce938d245bc0e505683c";
+          hash = "sha256-iu0vu31tNwgUji0A/doqvY8BvHQCZhDNcvGJN6bBYG4=";
+        };
+        npmDeps = pkgs.fetchNpmDeps {
+          name = "${pname}-${version}-npm-deps";
+          inherit src;
+          hash = "sha256-dHuhSAXgWP1wa71kq7P2wVVEEPYm5lsn1h+PRWCGDnQ=";
+        };
+        npmFlags = [ "--ignore-scripts" ];
+        nativeBuildInputs = with pkgs; [
+          nodejs
+          npmHooks.npmConfigHook
+        ];
+        lispLibs = with self; [
+          alexandria
+          cl-json
+          cl-base64
+          iolib
+          cl-ppcre
+          nclasses
+          bordeaux-threads
+          lparallel
+          parse-number
+          babel
+          # tests
+          lisp-unit2
+          spinneret
+          parenscript
+          # examples
+          lass
+        ];
+        systems = [
+          "cl-electron"
+          "cl-electron/tests"
+          "cl-electron/examples"
+        ];
+      };
+
       swank = build-with-compile-into-pwd rec {
         inherit (super.swank) pname lispLibs;
         version = "2.29.1";
