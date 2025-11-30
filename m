From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] numcpp: fix hash
Date: Sun, 30 Nov 2025 13:59:37 +0000
Message-ID: <466574.patch.8a5d306878c6@nixpkgs.nixlore.dev>
In-Reply-To: <466574@nixpkgs.nixlore.dev>
References: <466574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466574/commits/8a5d306878c66ef5b3ac0de8356d6a3eb3542556
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the build fails as:

    $ nix build --no-link -f. numcpp
    error: hash mismatch in fixed-output derivation '/nix/store/400wj7x27ipf7jwljr3p70d8hafrps77-source.drv':
         specified: sha256-+i4vUtd+UDP1e0Y+2Y31ldIWQenbtzssNrDazcU+tkQ=
            got:    sha256-5HWemgBhTUvoeommFOChWOplfEZPOXwQktkCeO5FnSU=
---
 pkgs/by-name/nu/numcpp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/nu/numcpp/package.nix b/pkgs/by-name/nu/numcpp/package.nix
index 67d29cd3f5b1..ffcfe74331a0 100644
--- a/pkgs/by-name/nu/numcpp/package.nix
+++ b/pkgs/by-name/nu/numcpp/package.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "dpilger26";
     repo = "NumCpp";
     tag = "Version_${finalAttrs.version}";
-    hash = "sha256-+i4vUtd+UDP1e0Y+2Y31ldIWQenbtzssNrDazcU+tkQ=";
+    hash = "sha256-5HWemgBhTUvoeommFOChWOplfEZPOXwQktkCeO5FnSU=";
   };
 
   patches = [ ./pytest-CMakeLists.patch ];
