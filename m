From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] fish: fix build with cmake 4.5
Date: Mon, 16 Nov 2026 08:25:11 +0000
Message-ID: <588926.patch.cfaa45a4ce03@nixpkgs.nixlore.dev>
In-Reply-To: <588926@nixpkgs.nixlore.dev>
References: <588926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588926/commits/cfaa45a4ce039476b2ad811ea4819ba69a4befc9
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fish/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/fi/fish/package.nix b/pkgs/by-name/fi/fish/package.nix
index 7db954cf9bc3..827f835ed525 100644
--- a/pkgs/by-name/fi/fish/package.nix
+++ b/pkgs/by-name/fi/fish/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  fetchpatch,
   buildPackages,
   coreutils,
   darwin,
@@ -192,6 +193,13 @@ stdenv.mkDerivation (finalAttrs: {
     # these tests fail, likely due to dumb terminal issues, but setting a TERM
     # doesn't help. Skipping them.
     ./skip-sgr-tests.patch
+
+    # fix build with cmake 4.5.0
+    # FIXME: remove with next update
+    (fetchpatch {
+      url = "https://github.com/fish-shell/fish-shell/commit/95dccbe55eefe73e526563296beded4a8407b8a8.diff";
+      hash = "sha256-iJPTdruRzoq222ILFqhftlQLjgmMP891ys6exiYX/qc=";
+    })
   ];
 
   # Fix FHS paths in tests
