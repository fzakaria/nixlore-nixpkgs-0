From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] writeTextFile: simplify meta.mainProgram
Date: Mon, 04 May 2026 09:23:30 +0000
Message-ID: <516396.patch.55f0cfdc928e@nixpkgs.nixlore.dev>
In-Reply-To: <516396@nixpkgs.nixlore.dev>
References: <516396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516396/commits/55f0cfdc928ee4866cc44a44444433e4ed9d2243
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/trivial-builders/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index 813d9cadbe22..4102719a639b 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -135,9 +135,10 @@ rec {
           meta =
             let
               matches = builtins.match "/bin/([^/]+)" destination;
+              isProgram = executable && matches != null;
             in
-            lib.optionalAttrs (executable && matches != null) {
-              mainProgram = lib.head matches;
+            {
+              ${if isProgram then "mainProgram" else null} = lib.head matches;
             }
             // meta
             // derivationArgs.meta or { };
