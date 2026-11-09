From: "Arjan Schrijver" <github@anymore.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] schildi-revenge: use system aws-lc, sqlite, zstd
Date: Mon, 09 Nov 2026 16:53:33 +0000
Message-ID: <585576.patch.b9788a928807@nixpkgs.nixlore.dev>
In-Reply-To: <585576@nixpkgs.nixlore.dev>
References: <585576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585576/commits/b9788a9288072e56c4380b81262a08bed16542bc
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/schildi-revenge/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/sc/schildi-revenge/package.nix b/pkgs/by-name/sc/schildi-revenge/package.nix
index cabc53b7c7c0..ff2b76889160 100644
--- a/pkgs/by-name/sc/schildi-revenge/package.nix
+++ b/pkgs/by-name/sc/schildi-revenge/package.nix
@@ -10,6 +10,10 @@
   cargo,
   rustc,
   rustPlatform,
+  pkg-config,
+  aws-lc,
+  sqlite,
+  zstd,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -37,6 +41,13 @@ stdenv.mkDerivation (finalAttrs: {
     cargo
     rustc
     rustPlatform.cargoSetupHook
+    pkg-config
+  ];
+
+  buildInputs = [
+    aws-lc
+    sqlite
+    zstd
   ];
 
   # Workaround for a Vergen related build failure
