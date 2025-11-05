From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] writeTextFile: pass destination and make it overridable
Date: Wed, 05 Nov 2025 17:27:20 +0000
Message-ID: <458888.patch.e269b3843b2d@nixpkgs.nixlore.dev>
In-Reply-To: <458888@nixpkgs.nixlore.dev>
References: <458888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458888/commits/e269b3843b2d96d7c2ab15c1e595361fd028433e
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/trivial-builders/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index 4c7a35e15bb6..ac90c92d6fa0 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -128,6 +128,7 @@ rec {
             pos
             text
             executable
+            destination
             checkPhase
             allowSubstitutes
             preferLocalBuild
@@ -148,7 +149,7 @@ rec {
         ]
       )
       ''
-        target=$out${lib.escapeShellArg destination}
+        target=$out$destination
         mkdir -p "$(dirname "$target")"
 
         if [ -e "$textPath" ]; then
