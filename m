From: "Elis Hirwing" <elis@hirwing.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-appservice-irc: use nodejs-slim_22
Date: Tue, 14 Jul 2026 17:06:57 +0000
Message-ID: <541879.patch.3a379a70a085@nixpkgs.nixlore.dev>
In-Reply-To: <541879@nixpkgs.nixlore.dev>
References: <541879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541879/commits/3a379a70a0857c4057ae040a22d9b6af03224fe4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nedb (bundled in matrix-appservice-irc 4.0.0) calls util.isDate which
was removed in Node.js 24. Pin to Node.js 22 until the package is
updated to a version that no longer depends on nedb.

(cherry picked from commit c182425f543b87f28b9510d7231eaeff13753c22)
---
 pkgs/by-name/ma/matrix-appservice-irc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/matrix-appservice-irc/package.nix b/pkgs/by-name/ma/matrix-appservice-irc/package.nix
index 52e4d4b8d854..6dcf8c5c3366 100644
--- a/pkgs/by-name/ma/matrix-appservice-irc/package.nix
+++ b/pkgs/by-name/ma/matrix-appservice-irc/package.nix
@@ -5,7 +5,7 @@
   fetchYarnDeps,
   fixup-yarn-lock,
   node-gyp-build,
-  nodejs-slim,
+  nodejs-slim_22,
   matrix-sdk-crypto-nodejs,
   nixosTests,
   nix-update-script,
@@ -42,7 +42,7 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = [
     fixup-yarn-lock
-    nodejs-slim
+    nodejs-slim_22
     yarn
     node-gyp-build
   ];
