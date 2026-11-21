From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] wayland: enable structuredAttrs, use literal instead of pname in url
Date: Sat, 21 Nov 2026 14:41:07 +0000
Message-ID: <591344.patch.fc94a4a9119f@nixpkgs.nixlore.dev>
In-Reply-To: <591344@nixpkgs.nixlore.dev>
References: <591344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591344/commits/fc94a4a9119fe65fd8a469a134a40bc140bc10b3
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wayland/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wa/wayland/package.nix b/pkgs/by-name/wa/wayland/package.nix
index 6eab477ef73c..c6979d8f4c90 100644
--- a/pkgs/by-name/wa/wayland/package.nix
+++ b/pkgs/by-name/wa/wayland/package.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchurl {
     url =
       with finalAttrs;
-      "https://gitlab.freedesktop.org/wayland/wayland/-/releases/${version}/downloads/${pname}-${version}.tar.xz";
+      "https://gitlab.freedesktop.org/wayland/wayland/-/releases/${version}/downloads/wayland-${version}.tar.xz";
     hash = "sha256-ZBduqkbklpkD4ob45e+DMa/8F/3wOsm1g4HSsjFit6M=";
   };
 
@@ -94,6 +94,8 @@ stdenv.mkDerivation (finalAttrs: {
     };
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Core Wayland window system code and protocol";
     longDescription = ''
