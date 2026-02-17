From: "mana-byte" <manaikilaut@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] sbclPackages.cl-colors-ng: init at 20260217-git
Date: Tue, 17 Feb 2026 11:38:35 +0000
Message-ID: <491363.patch.9d1558b8fdb3@nixpkgs.nixlore.dev>
In-Reply-To: <491363@nixpkgs.nixlore.dev>
References: <491363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491363/commits/9d1558b8fdb30d6899b37287b2c8363974b9172a
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lisp-modules/packages.nix | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/development/lisp-modules/packages.nix b/pkgs/development/lisp-modules/packages.nix
index 0d6a6ac1664d..263465fe6537 100644
--- a/pkgs/development/lisp-modules/packages.nix
+++ b/pkgs/development/lisp-modules/packages.nix
@@ -172,6 +172,26 @@ let
         nativeLibs = [ pkgs.fuse ];
       };
 
+      cl-colors-ng = build-asdf-system {
+        pname = "cl-colors-ng";
+        version = "20260217-git";
+        src = pkgs.fetchFromCodeberg {
+          owner = "cage";
+          repo = "cl-colors-ng";
+          rev = "310e6495e2";
+          hash = "sha256-6LmyvS6wQ2qJUmDn4oquXYHrPeVc6hWuT+v35z9X2VI=";
+        };
+        lispLibs = with self; [
+          alexandria
+          cl-ppcre
+          parse-number
+        ];
+        system = [
+          "cl-colors-ng"
+          "cl-colors-ng/tests"
+        ];
+      };
+
       cl-containers = build-asdf-system {
         inherit (super.cl-containers) pname version src;
         lispLibs = super.cl-containers.lispLibs ++ [ self.moptilities ];
