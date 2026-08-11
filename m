From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fortify-headers: enable strictDeps, enable structuredAttrs
Date: Tue, 11 Aug 2026 20:56:31 +0000
Message-ID: <551613.patch.f37bdbf2fcaf@nixpkgs.nixlore.dev>
In-Reply-To: <551613@nixpkgs.nixlore.dev>
References: <551613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551613/commits/f37bdbf2fcaf1e738dedb6a6f7f35db865b491f7
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/fortify-headers/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/fo/fortify-headers/package.nix b/pkgs/by-name/fo/fortify-headers/package.nix
index 6cd28de051dd..76def34c3f34 100644
--- a/pkgs/by-name/fo/fortify-headers/package.nix
+++ b/pkgs/by-name/fo/fortify-headers/package.nix
@@ -21,6 +21,8 @@ stdenv.mkDerivation (finalAttrs: {
     ./restore-macros.patch
   ];
 
+  strictDeps = true;
+
   dontBuild = true;
 
   installPhase = ''
@@ -36,6 +38,8 @@ stdenv.mkDerivation (finalAttrs: {
     url = "git://git.2f30.org/fortify-headers";
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Standalone header-based fortify-source implementation";
     homepage = "https://git.2f30.org/fortify-headers";
