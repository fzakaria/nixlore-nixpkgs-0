From: "Frank Vitale" <zmanvitale@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syswatch: fix build with system libraries
Date: Mon, 09 Nov 2026 17:23:58 +0000
Message-ID: <585595.patch.6cbaf4c4a1aa@nixpkgs.nixlore.dev>
In-Reply-To: <585595@nixpkgs.nixlore.dev>
References: <585595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585595/commits/6cbaf4c4a1aaf0fcdcc786ad4a325ef2ab6b5a5d
X-GitHub-Login: frankzvitale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/syswatch/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/sy/syswatch/package.nix b/pkgs/by-name/sy/syswatch/package.nix
index 55706a29169d..3437992352ae 100644
--- a/pkgs/by-name/sy/syswatch/package.nix
+++ b/pkgs/by-name/sy/syswatch/package.nix
@@ -3,6 +3,8 @@
   rustPlatform,
   fetchFromGitHub,
   versionCheckHook,
+  pkg-config,
+  zstd,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -20,6 +22,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-yhTPEVb3ezGAKrVbwTSyukGUayqgF0xu2dfD+mAXlo4=";
 
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ zstd ];
+
   nativeCheckInputs = [ versionCheckHook ];
 
   doInstallCheck = true;
