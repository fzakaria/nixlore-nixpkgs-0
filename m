From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] wayland: enable strictDeps
Date: Sat, 21 Nov 2026 14:41:06 +0000
Message-ID: <591344.patch.100a8788af85@nixpkgs.nixlore.dev>
In-Reply-To: <591344@nixpkgs.nixlore.dev>
References: <591344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591344/commits/100a8788af85509cab6e26665bd199080e760719
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wayland/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/wa/wayland/package.nix b/pkgs/by-name/wa/wayland/package.nix
index 46a705218881..6eab477ef73c 100644
--- a/pkgs/by-name/wa/wayland/package.nix
+++ b/pkgs/by-name/wa/wayland/package.nix
@@ -86,6 +86,8 @@ stdenv.mkDerivation (finalAttrs: {
     docbook_xml_dtd_42
   ];
 
+  strictDeps = true;
+
   passthru = {
     tests.pkg-config = testers.hasPkgConfigModules {
       package = finalAttrs.finalPackage;
