From: "Mike Shaver" <shaver@off.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tack: use system zstd
Date: Mon, 09 Nov 2026 22:51:39 +0000
Message-ID: <585755.patch.245c6a46b24b@nixpkgs.nixlore.dev>
In-Reply-To: <585755@nixpkgs.nixlore.dev>
References: <585755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585755/commits/245c6a46b24bac4420f2e64dd220224fba00e1e5
X-GitHub-Login: shaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tack/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ta/tack/package.nix b/pkgs/by-name/ta/tack/package.nix
index 4a5668a01fb9..3e6f387e3db9 100644
--- a/pkgs/by-name/ta/tack/package.nix
+++ b/pkgs/by-name/ta/tack/package.nix
@@ -3,6 +3,8 @@
   rustPlatform,
   fetchFromGitHub,
   nix-update-script,
+  pkg-config,
+  zstd,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tack";
@@ -18,6 +20,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-xTSLcORGg6nUzi+1Th74+/egs/zKT4qmnemLUosCtXQ=";
 
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ zstd ];
+
   prePatch = ''
     rm .cargo/config.toml
   '';
