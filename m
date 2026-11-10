From: "Marc Bornand" <dev.mbornand@systemb.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bendsql: Fix build by adding missing zstd dependency
Date: Tue, 10 Nov 2026 10:28:31 +0000
Message-ID: <586033.patch.a64cdeb5ace3@nixpkgs.nixlore.dev>
In-Reply-To: <586033@nixpkgs.nixlore.dev>
References: <586033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586033/commits/a64cdeb5ace37fa2af47c7eeefd134ddc11dc03f
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of: #570944
---
 pkgs/by-name/be/bendsql/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/be/bendsql/package.nix b/pkgs/by-name/be/bendsql/package.nix
index 47afd7653c68..6405b260da12 100644
--- a/pkgs/by-name/be/bendsql/package.nix
+++ b/pkgs/by-name/be/bendsql/package.nix
@@ -4,6 +4,7 @@
   fetchCrate,
   pkg-config,
   sqlite,
+  zstd,
   versionCheckHook,
   nix-update-script,
   testers,
@@ -24,7 +25,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [ pkg-config ];
 
-  buildInputs = [ sqlite ];
+  buildInputs = [
+    sqlite
+    zstd
+  ];
 
   env = {
     BENDSQL_BUILD_INFO = "nixpkgs";
