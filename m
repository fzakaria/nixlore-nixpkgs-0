From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-desktop-testing: gate systemd support on availableOn for static builds
Date: Mon, 30 Nov 2026 14:41:58 +0000
Message-ID: <595593.patch.7bbe2a98c141@nixpkgs.nixlore.dev>
In-Reply-To: <595593@nixpkgs.nixlore.dev>
References: <595593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595593/commits/7bbe2a98c14102a7d3a2533b2af323d901090eb5
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnome-desktop-testing/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-desktop-testing/package.nix b/pkgs/by-name/gn/gnome-desktop-testing/package.nix
index c4a8e85f99a4..b750d04abab0 100644
--- a/pkgs/by-name/gn/gnome-desktop-testing/package.nix
+++ b/pkgs/by-name/gn/gnome-desktop-testing/package.nix
@@ -7,6 +7,7 @@
   systemdLibs,
   fetchFromGitLab,
   nix-update-script,
+  systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -28,8 +29,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     glib
-    systemdLibs
-  ];
+  ]
+  ++ lib.optional systemdSupport systemdLibs;
 
   enableParallelBuilding = true;
 
