From: "Jasi" <normalc@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] perfect_dark: add `unstableGitUpdater`
Date: Sat, 06 Sep 2025 17:28:24 +0000
Message-ID: <440718.patch.1b885219da43@nixpkgs.nixlore.dev>
In-Reply-To: <440718@nixpkgs.nixlore.dev>
References: <440718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440718/commits/1b885219da43cf78b967ddcdd03eb7883e04df28
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/perfect_dark/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/pe/perfect_dark/package.nix b/pkgs/by-name/pe/perfect_dark/package.nix
index 44005b8e02d2..3d2976c808e2 100644
--- a/pkgs/by-name/pe/perfect_dark/package.nix
+++ b/pkgs/by-name/pe/perfect_dark/package.nix
@@ -8,6 +8,7 @@
   pkg-config,
   python3,
   zlib,
+  unstableGitUpdater,
   romID ? "ntsc-final",
 }:
 let
@@ -97,6 +98,10 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru = {
+    updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
+  };
+
   meta = {
     description = "Modern cross-platform port of Perfect Dark";
     longDescription = ''
