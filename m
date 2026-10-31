From: "Tobias Frischmann" <tobias.frischmann@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] utpm: 0.3.0 -> 0.4.1
Date: Sat, 31 Oct 2026 09:35:26 +0000
Message-ID: <581318.patch.fa0dc478f915@nixpkgs.nixlore.dev>
In-Reply-To: <581318@nixpkgs.nixlore.dev>
References: <581318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581318/commits/fa0dc478f915db59a721fc8ee2000b6903389548
X-GitHub-Login: ToBinio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ut/utpm/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ut/utpm/package.nix b/pkgs/by-name/ut/utpm/package.nix
index 958ec5582adb..78dbf072deb3 100644
--- a/pkgs/by-name/ut/utpm/package.nix
+++ b/pkgs/by-name/ut/utpm/package.nix
@@ -11,16 +11,21 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "utpm";
-  version = "0.3.0";
+  version = "0.4.1";
 
   src = fetchFromGitHub {
     owner = "typst-community";
     repo = "utpm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MGvPj+qF05zc2rPf1LxWVIpkZGOoDj09UfCZbQ/lBOM=";
+    hash = "sha256-zCULbcQi62uMDN39wk98R1qlgBSeAHgIML39S+HeVbY=";
   };
 
-  cargoHash = "sha256-eWEriaKakEIORrQgcD5hrvSVfGRS2kU8GKNAOTIFCo0=";
+  # Disable upstream's rustflags overrides to avoid CPU target issues
+  postPatch = ''
+    rm .cargo/config.toml
+  '';
+
+  cargoHash = "sha256-Le0rVPHgtEbB3UjqUXn3NWthI2cVGH28qZSJz0o6Vlg=";
 
   env.OPENSSL_NO_VENDOR = 1;
 
