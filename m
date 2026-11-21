From: "Albert Bogusz" <albert@bogusz.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zed-editor: Add apple-sdk_26 to buildInputs on Darwin
Date: Sat, 21 Nov 2026 02:40:50 +0000
Message-ID: <591131.patch.35addfb9678f@nixpkgs.nixlore.dev>
In-Reply-To: <591131@nixpkgs.nixlore.dev>
References: <591131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591131/commits/35addfb9678faff45be24d473482935932de6484
X-GitHub-Login: albertbogusz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream now requires macOS SDK 26 to build: https://github.com/zed-industries/zed/pull/65994
---
 pkgs/by-name/ze/zed-editor/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
index 32abf0c1dbe9..6618db4ec675 100644
--- a/pkgs/by-name/ze/zed-editor/package.nix
+++ b/pkgs/by-name/ze/zed-editor/package.nix
@@ -7,6 +7,7 @@
   protobuf,
   fontconfig,
   aws-lc,
+  apple-sdk_26,
   libgit2,
   openssl,
   sqlite,
@@ -176,6 +177,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libxext
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    apple-sdk_26
     # required by installPhase
     git
   ];
