From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] comet-gog_heroic: init at 0.2.0; comet-gog: refactor
Date: Fri, 15 Aug 2025 19:55:59 +0000
Message-ID: <434055.patch.f9528830cfc9@nixpkgs.nixlore.dev>
In-Reply-To: <434055@nixpkgs.nixlore.dev>
References: <434055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434055/commits/f9528830cfc944bc6fe8c23954bba66fe1edd403
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/comet-gog/package.nix | 39 ++++++++++++++++++++-------
 pkgs/top-level/all-packages.nix       |  2 ++
 2 files changed, 31 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/co/comet-gog/package.nix b/pkgs/by-name/co/comet-gog/package.nix
index f02b6a61c78e..01870f624414 100644
--- a/pkgs/by-name/co/comet-gog/package.nix
+++ b/pkgs/by-name/co/comet-gog/package.nix
@@ -1,37 +1,56 @@
 {
+  comet-gog_kind ? "latest",
+
   lib,
+  stdenv,
   rustPlatform,
   fetchFromGitHub,
-  protobuf,
+  buildPackages,
 }:
 
-rustPlatform.buildRustPackage rec {
+let
+  versionInfoTable = {
+    "latest" = {
+      version = "0.3.1";
+      srcHash = "sha256-asg2xp9A5abmsF+CgOa+ScK2sQwSNFQXD5Qnm76Iyhg=";
+      cargoHash = "sha256-K0lQuk2PBwnVlkRpYNo4Z7to/Lx2fY6RIlkgmMjvEtc=";
+    };
+    # version pin that is compatible with heroic
+    "heroic" = {
+      version = "0.2.0";
+      srcHash = "sha256-LAEt2i/SRABrz+y2CTMudrugifLgHNxkMSdC8PXYF0E=";
+      cargoHash = "sha256-SvDE+QqaSK0+4XgB3bdmqOtwxBDTlf7yckTR8XjmMXc=";
+    };
+  };
+
+  versionInfo = versionInfoTable.${comet-gog_kind};
+in
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "comet-gog";
-  version = "0.3.1";
+  inherit (versionInfo) version cargoHash;
 
   src = fetchFromGitHub {
     owner = "imLinguin";
     repo = "comet";
-    tag = "v${version}";
-    hash = "sha256-asg2xp9A5abmsF+CgOa+ScK2sQwSNFQXD5Qnm76Iyhg=";
+    tag = "v${finalAttrs.version}";
+    hash = versionInfo.srcHash;
     fetchSubmodules = true;
   };
 
-  cargoHash = "sha256-K0lQuk2PBwnVlkRpYNo4Z7to/Lx2fY6RIlkgmMjvEtc=";
-
   # error: linker `aarch64-linux-gnu-gcc` not found
   postPatch = ''
     rm .cargo/config.toml
   '';
 
-  env.PROTOC = lib.getExe' protobuf "protoc";
+  # TECHNICALLY, we could remove this, but then we'd be using the vendored precompiled protoc binary...
+  env.PROTOC = lib.getExe' buildPackages.protobuf "protoc";
 
   meta = {
-    changelog = "https://github.com/imLinguin/comet/releases/tag/v${version}";
+    changelog = "https://github.com/imLinguin/comet/releases/tag/${finalAttrs.src.tag}";
     description = "Open Source implementation of GOG Galaxy's Communication Service";
     homepage = "https://github.com/imLinguin/comet";
     license = lib.licenses.gpl3Plus;
     mainProgram = "comet";
     maintainers = with lib.maintainers; [ tomasajt ];
   };
-}
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index be7f042314fa..983c0ed16a72 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2643,6 +2643,8 @@ with pkgs;
 
   cocoapods-beta = lowPrio (callPackage ../development/tools/cocoapods { beta = true; });
 
+  comet-gog_heroic = callPackage ../by-name/co/comet-gog/package.nix { comet-gog_kind = "heroic"; };
+
   compass = callPackage ../development/tools/compass { };
 
   cone = callPackage ../development/compilers/cone {
