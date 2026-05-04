From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] writeTextFile: lower destination assertion to its value
Date: Mon, 04 May 2026 09:23:28 +0000
Message-ID: <516396.patch.26a8b0882916@nixpkgs.nixlore.dev>
In-Reply-To: <516396@nixpkgs.nixlore.dev>
References: <516396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516396/commits/26a8b0882916e6b257220d0e9da0c33b3446b396
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/trivial-builders/default.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index ac90c92d6fa0..b3df2346160c 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -111,12 +111,6 @@ rec {
       derivationArgs ? { },
       pos ? builtins.unsafeGetAttrPos "name" args,
     }@args:
-    assert lib.assertMsg (destination != "" -> (lib.hasPrefix "/" destination && destination != "/")) ''
-      destination must be an absolute path, relative to the derivation's out path,
-      got '${destination}' instead.
-
-      Ensure that the path starts with a / and specifies at least the filename.
-    '';
 
     let
       matches = builtins.match "/bin/([^/]+)" destination;
@@ -128,11 +122,18 @@ rec {
             pos
             text
             executable
-            destination
             checkPhase
             allowSubstitutes
             preferLocalBuild
             ;
+          destination =
+            assert lib.assertMsg (destination != "" -> (lib.hasPrefix "/" destination && destination != "/")) ''
+              destination must be an absolute path, relative to the derivation's out path,
+              got '${destination}' instead.
+
+              Ensure that the path starts with a / and specifies at least the filename.
+            '';
+            destination;
           passAsFile = [ "text" ] ++ derivationArgs.passAsFile or [ ];
           meta =
             lib.optionalAttrs (executable && matches != null) {
