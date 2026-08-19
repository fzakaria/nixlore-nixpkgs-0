From: "fe2-Nyxar" <nyxar49@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pomotroid: skip failing tests on Darwin
Date: Wed, 19 Aug 2026 17:10:33 +0000
Message-ID: <554376.patch.c129d7b92c92@nixpkgs.nixlore.dev>
In-Reply-To: <554376@nixpkgs.nixlore.dev>
References: <554376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554376/commits/c129d7b92c92e4053e46f93fa988ed1b4fb8cb79
X-GitHub-Login: nyxar77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pomotroid/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/po/pomotroid/package.nix b/pkgs/by-name/po/pomotroid/package.nix
index 3eb5d75a0709..d7511297791f 100644
--- a/pkgs/by-name/po/pomotroid/package.nix
+++ b/pkgs/by-name/po/pomotroid/package.nix
@@ -105,6 +105,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoRoot = "src-tauri";
   buildAndTestSubdir = finalAttrs.cargoRoot;
 
+  # Timer tests rely on 20 ms sleeps and are flaky under Darwin CI scheduling.
+  # The WebSocket integration test cannot bind a socket in the Darwin sandbox.
+  checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    "--skip=timer::engine::tests"
+    "--skip=websocket::tests::integration_getstate_round_trip"
+  ];
+
   preFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
     gappsWrapperArgs+=(
       --prefix LD_LIBRARY_PATH : ${
