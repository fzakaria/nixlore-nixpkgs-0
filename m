From: "Marc Bornand" <dev.mbornand@systemb.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blogr-cli: Add missing dependencies
Date: Tue, 10 Nov 2026 12:25:59 +0000
Message-ID: <586066.patch.75be2c36de01@nixpkgs.nixlore.dev>
In-Reply-To: <586066@nixpkgs.nixlore.dev>
References: <586066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586066/commits/75be2c36de01b0f1655d56b9f65e88be6bda131d
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of: #570939 (libgit2)
Part of: #570943 (oniguruma)
Part of: #570940 (sqlite)
---
 pkgs/by-name/bl/blogr-cli/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bl/blogr-cli/package.nix b/pkgs/by-name/bl/blogr-cli/package.nix
index e823b31e1ba2..9d12c413e4e5 100644
--- a/pkgs/by-name/bl/blogr-cli/package.nix
+++ b/pkgs/by-name/bl/blogr-cli/package.nix
@@ -3,6 +3,9 @@
   rustPlatform,
   fetchFromGitHub,
   pkg-config,
+  libgit2,
+  oniguruma,
+  sqlite,
   openssl,
 }:
 
@@ -21,7 +24,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoHash = "sha256-qRjObQBrJNXCOSQC6nlrxeRQiWbjQ297accEHgCuRLI=";
 
   nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ openssl ];
+  buildInputs = [
+    libgit2
+    oniguruma
+    openssl
+    sqlite
+  ];
 
   meta = {
     description = "Write, edit, and publish your blog without ever leaving your terminal";
