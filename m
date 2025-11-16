From: "sdaqo" <sdaqo.dev@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libemf2svg: fix build
Date: Sun, 16 Nov 2025 21:38:14 +0000
Message-ID: <462387.patch.381bfb1b580c@nixpkgs.nixlore.dev>
In-Reply-To: <462387@nixpkgs.nixlore.dev>
References: <462387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462387/commits/381bfb1b580c2ef7b55cc81726b34bba5bf03f6f
X-GitHub-Login: sdaqo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libemf2svg/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/li/libemf2svg/package.nix b/pkgs/by-name/li/libemf2svg/package.nix
index fcddf49be644..7d2b29e41b20 100644
--- a/pkgs/by-name/li/libemf2svg/package.nix
+++ b/pkgs/by-name/li/libemf2svg/package.nix
@@ -26,6 +26,10 @@ stdenv.mkDerivation rec {
     libpng
   ];
 
+  cmakeFlags = [
+    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
+  ];
+
   meta = with lib; {
     description = "Microsoft EMF to SVG conversion library";
     mainProgram = "emf2svg-conv";
