From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kanri: run nixfmt
Date: Sun, 24 Aug 2025 06:56:04 +0000
Message-ID: <436383.patch.3fc71b5d7a48@nixpkgs.nixlore.dev>
In-Reply-To: <436383@nixpkgs.nixlore.dev>
References: <436383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436383/commits/3fc71b5d7a488c13474efd003047ddcb415e5e2d
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kanri/package.nix | 21 ++++++++++-----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ka/kanri/package.nix b/pkgs/by-name/ka/kanri/package.nix
index beaf4956cbe2..53022bd47288 100644
--- a/pkgs/by-name/ka/kanri/package.nix
+++ b/pkgs/by-name/ka/kanri/package.nix
@@ -33,19 +33,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-z0RLQ6n3hdsaBy3BiIOpuvpPBq3ST02r7lfsGfJypb8=";
   };
 
-  nativeBuildInputs =
-    [
-      nodejs
-      cargo-tauri.hook
+  nativeBuildInputs = [
+    nodejs
+    cargo-tauri.hook
 
-      yarnConfigHook
-      yarnBuildHook
+    yarnConfigHook
+    yarnBuildHook
 
-      pkg-config
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      wrapGAppsHook4
-    ];
+    pkg-config
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    wrapGAppsHook4
+  ];
 
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     glib-networking
