From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nushellPlugins.gstat: `__structuredAttrs` & fix build
Date: Sat, 07 Nov 2026 23:26:56 +0000
Message-ID: <584739.patch.36851ce26455@nixpkgs.nixlore.dev>
In-Reply-To: <584739@nixpkgs.nixlore.dev>
References: <584739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584739/commits/36851ce2645521703c183c8132c4c28744816ea0
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nushell/plugins/gstat/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/nu/nushell/plugins/gstat/package.nix b/pkgs/by-name/nu/nushell/plugins/gstat/package.nix
index 150a0baaa849..8e04cb6f13f2 100644
--- a/pkgs/by-name/nu/nushell/plugins/gstat/package.nix
+++ b/pkgs/by-name/nu/nushell/plugins/gstat/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   rustPlatform,
+  libgit2,
   openssl,
   nushell,
   pkg-config,
@@ -17,8 +18,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     cargoHash
     ;
 
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ pkg-config ] ++ lib.optionals stdenv.cc.isClang [ rustPlatform.bindgenHook ];
-  buildInputs = [ openssl ];
+  buildInputs = [
+    libgit2
+    openssl
+  ];
 
   buildAndTestSubdir = "crates/nu_plugin_gstat";
 
