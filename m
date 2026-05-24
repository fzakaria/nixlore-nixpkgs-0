From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gexiv2_0_16: fix cross compilation
Date: Sun, 24 May 2026 00:02:42 +0000
Message-ID: <523489.patch.320d9131d255@nixpkgs.nixlore.dev>
In-Reply-To: <523489@nixpkgs.nixlore.dev>
References: <523489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523489/commits/320d9131d2550fe1a6b543d12900f20b70bf30d1
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gi-docgen is only used at build time, so place it in
`nativeBuildInputs` (or rather, remove the extra copy from
`buildInputs`). for the upstream build script to discover the gi-docgen
from `nativeBuildInputs`, it needs a `pkg-config` that would search
there instead of in `buildInputs`, i.e. `depsBuildBuild = [ pkg-config ];`
---
 pkgs/by-name/ge/gexiv2_0_16/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ge/gexiv2_0_16/package.nix b/pkgs/by-name/ge/gexiv2_0_16/package.nix
index 4bfb01eddae5..800d2f25767a 100644
--- a/pkgs/by-name/ge/gexiv2_0_16/package.nix
+++ b/pkgs/by-name/ge/gexiv2_0_16/package.nix
@@ -31,6 +31,10 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "2W+JXyRTn5ZvV3srskia6E+CMpcKjQwGTkoAdHSne7s=";
   };
 
+  depsBuildBuild = [
+    pkg-config
+  ];
+
   nativeBuildInputs = [
     meson
     ninja
@@ -46,7 +50,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     glib
-    gi-docgen
   ];
 
   propagatedBuildInputs = [
