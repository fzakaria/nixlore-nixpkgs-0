From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] wayland-scanner: enable strictDeps
Date: Sat, 21 Nov 2026 14:41:04 +0000
Message-ID: <591344.patch.12a7e71eb77d@nixpkgs.nixlore.dev>
In-Reply-To: <591344@nixpkgs.nixlore.dev>
References: <591344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591344/commits/12a7e71eb77df03240317bf4368edcdf3c6ecb34
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wayland-scanner/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/wa/wayland-scanner/package.nix b/pkgs/by-name/wa/wayland-scanner/package.nix
index 04faf62ab1c5..0cf5c41eb85c 100644
--- a/pkgs/by-name/wa/wayland-scanner/package.nix
+++ b/pkgs/by-name/wa/wayland-scanner/package.nix
@@ -42,6 +42,8 @@ stdenv.mkDerivation (finalAttrs: {
     libxml2
   ];
 
+  strictDeps = true;
+
   passthru = {
     tests.pkg-config = testers.hasPkgConfigModules {
       package = finalAttrs.finalPackage;
