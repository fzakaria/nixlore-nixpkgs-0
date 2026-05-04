From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] writeTextFile: lower matches let-in down to meta's value
Date: Mon, 04 May 2026 09:23:29 +0000
Message-ID: <516396.patch.6efcea0362c5@nixpkgs.nixlore.dev>
In-Reply-To: <516396@nixpkgs.nixlore.dev>
References: <516396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516396/commits/6efcea0362c574022c4bc7643c10403eaecb57fe
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/trivial-builders/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index b3df2346160c..813d9cadbe22 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -112,9 +112,6 @@ rec {
       pos ? builtins.unsafeGetAttrPos "name" args,
     }@args:
 
-    let
-      matches = builtins.match "/bin/([^/]+)" destination;
-    in
     runCommand name
       (
         {
@@ -136,6 +133,9 @@ rec {
             destination;
           passAsFile = [ "text" ] ++ derivationArgs.passAsFile or [ ];
           meta =
+            let
+              matches = builtins.match "/bin/([^/]+)" destination;
+            in
             lib.optionalAttrs (executable && matches != null) {
               mainProgram = lib.head matches;
             }
