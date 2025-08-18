From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] buildEnv: remove redundant pname-version-name assertion
Date: Mon, 18 Aug 2025 20:19:59 +0000
Message-ID: <434815.patch.0efccf1dd9dc@nixpkgs.nixlore.dev>
In-Reply-To: <434815@nixpkgs.nixlore.dev>
References: <434815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434815/commits/0efccf1dd9dc8d02c9aed4371e12c6711323d02f
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Delegate such a check to stdenv.mkDerivation.
---
 pkgs/build-support/buildenv/default.nix | 4 ----
 pkgs/test/buildenv.nix                  | 2 --
 2 files changed, 6 deletions(-)

diff --git a/pkgs/build-support/buildenv/default.nix b/pkgs/build-support/buildenv/default.nix
index 08a271080655..9b7a828b8293 100644
--- a/pkgs/build-support/buildenv/default.nix
+++ b/pkgs/build-support/buildenv/default.nix
@@ -121,10 +121,6 @@ lib.makeOverridable (
           (lib.remove null)
         ];
       in
-      assert
-        args ? name
-        || (args ? pname && args ? version)
-        || throw "buildEnv: expects arguments 'pname' and 'version', or 'name'";
       compatArgs
       // derivationArgs
       // {
diff --git a/pkgs/test/buildenv.nix b/pkgs/test/buildenv.nix
index 3d4f1477c49a..8ca7a1d7b2e4 100644
--- a/pkgs/test/buildenv.nix
+++ b/pkgs/test/buildenv.nix
@@ -34,8 +34,6 @@ let
         }).name;
       expected = "test-env-1.0";
     };
-
-    testMissingNameThrows = testingThrow (buildEnv { paths = [ ]; }).drvPath;
   };
 
   tests-passthru-paths = {
