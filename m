From: "Florian Franzen" <Florian.Franzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] polkadot: add updateScript
Date: Thu, 24 Sep 2026 16:15:35 +0000
Message-ID: <566564.patch.5a35094abe12@nixpkgs.nixlore.dev>
In-Reply-To: <566564@nixpkgs.nixlore.dev>
References: <566564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566564/commits/5a35094abe1287a14c65e25d66de066a764518be
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/polkadot/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/po/polkadot/package.nix b/pkgs/by-name/po/polkadot/package.nix
index a623d3d77ce3..9aed4dd09e15 100644
--- a/pkgs/by-name/po/polkadot/package.nix
+++ b/pkgs/by-name/po/polkadot/package.nix
@@ -2,6 +2,7 @@
   cacert,
   fetchFromGitHub,
   lib,
+  nix-update-script,
   openssl,
   pkg-config,
   protobuf,
@@ -76,6 +77,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ROCKSDB_LIB_DIR = "${rocksdb}/lib";
   };
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version-regex=polkadot-stable(\\d{4}(?:-\\d+)?)$" ];
+  };
+
   meta = {
     description = "Implementation of a https://polkadot.network node in Rust based on the Substrate framework";
     homepage = "https://github.com/paritytech/polkadot-sdk";
