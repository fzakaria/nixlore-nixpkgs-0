From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 73/82] helion: link the Swift stdlib for native AoT
Date: Wed, 14 Oct 2026 12:58:19 +0000
Message-ID: <574002.patch.121b9377c504@nixpkgs.nixlore.dev>
In-Reply-To: <574002@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002/commits/121b9377c50476dc213903cf6e9de2e8bcf3b37c
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/helion/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/he/helion/package.nix b/pkgs/by-name/he/helion/package.nix
index f873c818f001..8e9f29edd2c5 100644
--- a/pkgs/by-name/he/helion/package.nix
+++ b/pkgs/by-name/he/helion/package.nix
@@ -25,7 +25,7 @@
   libxrender,
   libxxf86vm,
   pipewire,
-  swift,
+  swiftPackages,
   udev,
   wayland,
   zlib,
@@ -90,7 +90,7 @@ buildDotnetModule (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isLinux [ alsa-lib ]
   # Required by the NativeAOT runtime on darwin
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    swift
+    swiftPackages.stdlib
     darwin.ICU
   ];
 
