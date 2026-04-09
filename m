From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nix-functional-tests: move env variables into env for structuredAttrs
Date: Thu, 09 Apr 2026 10:44:08 +0000
Message-ID: <508281.patch.4cc131092c01@nixpkgs.nixlore.dev>
In-Reply-To: <508281@nixpkgs.nixlore.dev>
References: <508281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508281/commits/4cc131092c01293740c6f51b3a5e85d9fca5b7b7
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nix/modular/tests/functional/package.nix             | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/package-management/nix/modular/tests/functional/package.nix b/pkgs/tools/package-management/nix/modular/tests/functional/package.nix
index 1cd52f7d5057..67de37a05de1 100644
--- a/pkgs/tools/package-management/nix/modular/tests/functional/package.nix
+++ b/pkgs/tools/package-management/nix/modular/tests/functional/package.nix
@@ -62,6 +62,11 @@ mkMesonDerivation (
       nix-expr
     ];
 
+    env = lib.optionalAttrs (test-daemon != null) {
+      NIX_DAEMON_PACKAGE = test-daemon;
+      _NIX_TEST_CLIENT_VERSION = nix-cli.version;
+    };
+
     preConfigure =
       # TEMP hack for Meson before make is gone, where
       # `src/nix-functional-tests` is during the transition a symlink and
@@ -93,8 +98,4 @@ mkMesonDerivation (
     };
 
   }
-  // lib.optionalAttrs (test-daemon != null) {
-    NIX_DAEMON_PACKAGE = test-daemon;
-    _NIX_TEST_CLIENT_VERSION = nix-cli.version;
-  }
 )
