From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] upower: drop unused systemd dependency
Date: Tue, 08 Sep 2026 21:02:29 +0000
Message-ID: <561420.patch.1813448fbb91@nixpkgs.nixlore.dev>
In-Reply-To: <561420@nixpkgs.nixlore.dev>
References: <561420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561420/commits/1813448fbb91c970952cd655ed37c5fae0e12d44
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/up/upower/package.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/by-name/up/upower/package.nix b/pkgs/by-name/up/upower/package.nix
index a317da29cb3c..9611803fed93 100644
--- a/pkgs/by-name/up/upower/package.nix
+++ b/pkgs/by-name/up/upower/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitLab,
-  fetchpatch,
   makeWrapper,
   pkg-config,
   libxslt,
@@ -30,8 +29,6 @@
     && stdenv.hostPlatform.emulatorAvailable buildPackages,
   buildPackages,
   gobject-introspection,
-  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
-  systemd,
 }:
 
 assert withDocs -> withIntrospection;
@@ -109,9 +106,6 @@ stdenv.mkDerivation (finalAttrs: {
       pp.packaging
     ]))
   ]
-  ++ lib.optionals withSystemd [
-    systemd
-  ]
   ++ lib.optionals useIMobileDevice [
     libimobiledevice
   ];
