From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] writeTextFile: reference finalAttrs destination and executable
Date: Wed, 05 Nov 2025 17:27:25 +0000
Message-ID: <458888.patch.363654f8e5b8@nixpkgs.nixlore.dev>
In-Reply-To: <458888@nixpkgs.nixlore.dev>
References: <458888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458888/commits/363654f8e5b8ddb69cbb864bcde90b630eb39f3b
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/trivial-builders/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index c1caa4eb1eda..891e3f2109be 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -155,8 +155,8 @@ rec {
 
           meta =
             let
-              matches = builtins.match "/bin/([^/]+)" destination;
-              isProgram = executable && matches != null;
+              matches = builtins.match "/bin/([^/]+)" finalAttrs.destination;
+              isProgram = finalAttrs.executable && matches != null;
             in
             {
               ${if isProgram then "mainProgram" else null} = lib.head matches;
