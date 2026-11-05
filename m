From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rio: fix build with system libs
Date: Thu, 05 Nov 2026 19:35:40 +0000
Message-ID: <583756.patch.edb53d638417@nixpkgs.nixlore.dev>
In-Reply-To: <583756@nixpkgs.nixlore.dev>
References: <583756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583756/commits/edb53d6384175beb6390e711264723c802c3c2dd
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ri/rio/package.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ri/rio/package.nix b/pkgs/by-name/ri/rio/package.nix
index e657b3338116..4471f4e5620c 100644
--- a/pkgs/by-name/ri/rio/package.nix
+++ b/pkgs/by-name/ri/rio/package.nix
@@ -24,6 +24,7 @@
   libxi,
   libxrandr,
   libxcb,
+  oniguruma,
   withWayland ? !stdenv.hostPlatform.isDarwin,
   wayland,
   testers,
@@ -77,11 +78,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   runtimeDependencies = rlinkLibs;
 
-  buildInputs =
-    rlinkLibs
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      darwin.libutil
-    ];
+  buildInputs = [
+    oniguruma
+  ]
+  ++ rlinkLibs
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    darwin.libutil
+  ];
 
   outputs = [
     "out"
