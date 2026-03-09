From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] node-packages: add nodejs.npm to buildInputs for npm availability
Date: Mon, 09 Mar 2026 00:42:16 +0000
Message-ID: <498077.patch.8b6bb2a2ded7@nixpkgs.nixlore.dev>
In-Reply-To: <498077@nixpkgs.nixlore.dev>
References: <498077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498077/commits/8b6bb2a2ded751b7dbda0a57a3b25c12369e3b61
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/node-packages/node-env.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/node-packages/node-env.nix b/pkgs/development/node-packages/node-env.nix
index 55d96e0b4a93..ee17416f066d 100644
--- a/pkgs/development/node-packages/node-env.nix
+++ b/pkgs/development/node-packages/node-env.nix
@@ -38,7 +38,10 @@ let
     stdenv.mkDerivation {
       name = "node-tarball-${name}-${version}";
       inherit src;
-      buildInputs = [ nodejs ];
+      buildInputs = [
+        nodejs
+        nodejs.npm
+      ];
       buildPhase = ''
         export HOME=$TMPDIR
         tgzFile=$(npm pack | tail -n 1) # Hooks to the pack command will add output (https://docs.npmjs.com/misc/scripts)
@@ -546,6 +549,7 @@ let
           tarWrapper
           python
           nodejs
+          nodejs.npm
         ]
         ++ lib.optional (stdenv.hostPlatform.isLinux) pkgs.util-linux
         ++ lib.optional (stdenv.hostPlatform.isDarwin) libtool
@@ -668,6 +672,7 @@ let
           tarWrapper
           python
           nodejs
+          nodejs.npm
         ]
         ++ lib.optional (stdenv.hostPlatform.isLinux) pkgs.util-linux
         ++ lib.optional (stdenv.hostPlatform.isDarwin) libtool
