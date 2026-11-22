From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ratspeak: 1.0.44 -> 1.1.1
Date: Sun, 22 Nov 2026 07:27:57 +0000
Message-ID: <591620.patch.d16fc177f40e@nixpkgs.nixlore.dev>
In-Reply-To: <591620@nixpkgs.nixlore.dev>
References: <591620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591620/commits/d16fc177f40e4a2f1b1bacadbbc914b3b6945d20
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelogs:
 - https://github.com/ratspeak/Ratspeak/releases#release-v1.1.0
 - https://github.com/ratspeak/Ratspeak/releases#release-v1.1.1
---
 pkgs/by-name/ra/ratspeak/package.nix | 97 ++++++++++++++--------------
 1 file changed, 48 insertions(+), 49 deletions(-)

diff --git a/pkgs/by-name/ra/ratspeak/package.nix b/pkgs/by-name/ra/ratspeak/package.nix
index 6a8de85fd604..54a751ed2eed 100644
--- a/pkgs/by-name/ra/ratspeak/package.nix
+++ b/pkgs/by-name/ra/ratspeak/package.nix
@@ -21,60 +21,59 @@
   withExperimentalVoice ? true,
 }:
 
-let
-  # Ratspeak resolves its protocol crates by relative path from sibling
-  # checkouts (../rsReticulum and friends). Upstream does not tag the
-  # siblings together with every app release, so each one is pinned to the
-  # revision current at the v1.0.25 release date.
-  rsReticulum = fetchFromGitHub {
-    owner = "ratspeak";
-    repo = "rsReticulum";
-    tag = "ratspeak-v1.0.43";
-    hash = "sha256-9B+Hn1fCoD9lE+Nmc8o2u3X96rgJXMWY/6Sakm6cCnU=";
-  };
-  rsLXMF = fetchFromGitHub {
-    owner = "ratspeak";
-    repo = "rsLXMF";
-    tag = "ratspeak-v1.0.43";
-    hash = "sha256-j7CjS5UUj6nOCZT7yu7tv20u4JTjKcFxEQVg1MTTbeA=";
-  };
-  rsLXST = fetchFromGitHub {
-    owner = "ratspeak";
-    repo = "rsLXST";
-    tag = "ratspeak-v1.0.43";
-    hash = "sha256-e8+Ary6VpZ/WZJL1si5LqjzQhYD7QNN6o81cOjQCN8g=";
-  };
-  lrgp-rs = fetchFromGitHub {
-    owner = "ratspeak";
-    repo = "lrgp-rs";
-    tag = "ratspeak-v1.0.43";
-    hash = "sha256-9BC58C3PGT/wIUwMti08b457feGkB0BT8WbOOLj0V6Q=";
-  };
-in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ratspeak";
-  version = "1.0.43";
+  version = "1.1.1";
   __structuredAttrs = true;
 
-  src = fetchFromGitHub {
-    owner = "ratspeak";
-    repo = "Ratspeak";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-JD8cxnh5vYgAZsKroJpy6yRxdAhI/ZI4dB0q4zwQ2N0=";
-  };
+  srcs = [
+    (fetchFromGitHub {
+      name = "ratspeak";
+      owner = "ratspeak";
+      repo = "Ratspeak";
+      tag = "v${finalAttrs.version}";
+      hash = "sha256-nOoCXT7UTzpgToWVEvlKTK8JdC7YdCDnswh2Td83/7E=";
+    })
+    # The app expects the protocol repos next to its own checkout.
+    # rsLXST must be in tree even when it's disabled for the build. See:
+    # https://docs.ratspeak.org/docs/reference/building-from-source#common-build-problems
+    # Ratspeak resolves its protocol crates by relative path from sibling
+    # checkouts (../rsReticulum and friends). Upstream does not tag the
+    # siblings together with every app release, so each one is pinned to the
+    # revision current at the v1.0.25 release date.
+    (fetchFromGitHub {
+      name = "rsReticulum";
+      owner = "ratspeak";
+      repo = "rsReticulum";
+      tag = "ratspeak-v${finalAttrs.version}";
+      hash = "sha256-wp9qTj7wL8D/JG1C4GYrI8/n0gPAUGp0iuv2ZzBtkh4=";
+    })
+    (fetchFromGitHub {
+      name = "rsLXMF";
+      owner = "ratspeak";
+      repo = "rsLXMF";
+      tag = "ratspeak-v${finalAttrs.version}";
+      hash = "sha256-r8O1+e7/h553vXmdS0FdabZY5IbrrHjOs4EC+5BytQc=";
+    })
+    (fetchFromGitHub {
+      name = "rsLXST";
+      owner = "ratspeak";
+      repo = "rsLXST";
+      tag = "ratspeak-v${finalAttrs.version}";
+      hash = "sha256-df/B3fwlIk1d7N8FeKqS7JyNv1gRFa/Bb2d2xjYGPd4=";
+    })
+    (fetchFromGitHub {
+      name = "lrgp-rs";
+      owner = "ratspeak";
+      repo = "lrgp-rs";
+      tag = "ratspeak-v${finalAttrs.version}";
+      hash = "sha256-9BC58C3PGT/wIUwMti08b457feGkB0BT8WbOOLj0V6Q=";
+    })
+  ];
 
-  # The app expects the protocol repos next to its own checkout.
-  # rsLXST must be in tree even when it's disabled for the build. See:
-  # https://docs.ratspeak.org/docs/reference/building-from-source#common-build-problems
-  postUnpack = ''
-    cp -r ${rsReticulum} rsReticulum
-    cp -r ${rsLXMF} rsLXMF
-    cp -r ${rsLXST} rsLXST
-    cp -r ${lrgp-rs} lrgp-rs
-    chmod -R u+w rsReticulum rsLXMF rsLXST lrgp-rs
-  '';
+  sourceRoot = "ratspeak";
 
-  cargoHash = "sha256-VXduGeMzGvuMLUa/tFk0N+zmbDqh8cwZGs5IAYGHxLQ=";
+  cargoHash = "sha256-qvESPXDxKJEXAWNimvSL9murCHG4mvG94kQvvcHAjN4=";
   cargoRoot = "src-tauri";
   buildAndTestSubdir = finalAttrs.cargoRoot;
   buildNoDefaultFeatures = !withExperimentalVoice;
@@ -118,7 +117,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Reticulum and LXMF client with messaging, file sharing, voice calls and LoRa support";
     homepage = "https://github.com/ratspeak/Ratspeak";
-    changelog = "https://github.com/ratspeak/Ratspeak/releases/tag/${finalAttrs.src.tag}";
+    changelog = "https://github.com/ratspeak/Ratspeak/releases/tag/v${finalAttrs.version}";
     license =
       with lib.licenses;
       # https://github.com/ratspeak/Ratspeak/blob/v1.0.43/NOTICE
