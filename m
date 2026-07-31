From: "Karl Beecken" <karl@beecken.berlin>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] prime-server: add simple passthru test
Date: Fri, 31 Jul 2026 11:44:32 +0000
Message-ID: <547724.patch.fe96b3eb269c@nixpkgs.nixlore.dev>
In-Reply-To: <547724@nixpkgs.nixlore.dev>
References: <547724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547724/commits/fe96b3eb269ca91dd4a5d203229f826569630dae
X-GitHub-Login: karlbeecken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prime-server/package.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/pkgs/by-name/pr/prime-server/package.nix b/pkgs/by-name/pr/prime-server/package.nix
index 30c6dcbcb7e6..c840bbea61e7 100644
--- a/pkgs/by-name/pr/prime-server/package.nix
+++ b/pkgs/by-name/pr/prime-server/package.nix
@@ -8,6 +8,7 @@
   zeromq,
   czmq,
   libsodium,
+  runCommand,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -33,6 +34,24 @@ stdenv.mkDerivation (finalAttrs: {
     zeromq
   ];
 
+  passthru.tests.simple =
+    runCommand "prime-server-test"
+      {
+        nativeBuildInputs = [
+          finalAttrs.finalPackage
+          curl
+        ];
+      }
+      ''
+        prime_serverd tcp://127.0.0.1:8001 1 0 &
+        pid=$!
+        trap 'kill $pid' EXIT
+
+        test "$(curl -fsS --retry 30 --retry-delay 1 --retry-connrefused 'http://127.0.0.1:8001/is_prime?possible_prime=17')" = 17
+
+        touch "$out"
+      '';
+
   meta = {
     description = "Non-blocking (web)server API for distributed computing and SOA based on zeromq";
     homepage = "https://github.com/kevinkreiser/prime_server";
