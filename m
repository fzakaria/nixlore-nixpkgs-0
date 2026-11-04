From: "Philipp Jungkamp" <philipp@jungkamp.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intel-media-driver: Use github releases for nix-update
Date: Wed, 04 Nov 2026 22:49:57 +0000
Message-ID: <583361.patch.4c2a6bff570f@nixpkgs.nixlore.dev>
In-Reply-To: <583361@nixpkgs.nixlore.dev>
References: <583361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583361/commits/4c2a6bff570f12f7bf5f49627bd9b47a1d7a9034
X-GitHub-Login: pjungkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intel-media-driver/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/in/intel-media-driver/package.nix b/pkgs/by-name/in/intel-media-driver/package.nix
index 13f15f93c4c7..9af214ca6476 100644
--- a/pkgs/by-name/in/intel-media-driver/package.nix
+++ b/pkgs/by-name/in/intel-media-driver/package.nix
@@ -11,6 +11,7 @@
   libdrm,
   enableX11 ? stdenv.hostPlatform.isLinux,
   libx11,
+  nix-update-script,
   # for passhtru.tests
   pkgsi686Linux,
 }:
@@ -76,6 +77,13 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (pkgsi686Linux) intel-media-driver;
   };
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--use-github-releases"
+      "--version-regex=intel-media-(.*[.].*[.].*)"
+    ];
+  };
+
   meta = {
     description = "Intel Media Driver for VAAPI — Broadwell+ iGPUs";
     longDescription = ''
