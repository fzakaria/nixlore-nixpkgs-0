From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boehmgc: enable strictDeps, use tag
Date: Thu, 27 Aug 2026 11:10:58 +0000
Message-ID: <557020.patch.3117f84f1db3@nixpkgs.nixlore.dev>
In-Reply-To: <557020@nixpkgs.nixlore.dev>
References: <557020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557020/commits/3117f84f1db370861f63bbf2448b71b87df3c0bb
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/boehmgc/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bo/boehmgc/package.nix b/pkgs/by-name/bo/boehmgc/package.nix
index 41a6a88764a6..9a0d3c9d34d5 100644
--- a/pkgs/by-name/bo/boehmgc/package.nix
+++ b/pkgs/by-name/bo/boehmgc/package.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "bdwgc";
     repo = "bdwgc";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-5yeAB5Y92YjOutwRXBJkMxoOLkmzmqIJs4PirKX89fE=";
   };
 
@@ -43,6 +43,8 @@ stdenv.mkDerivation (finalAttrs: {
     autoreconfHook
   ];
 
+  strictDeps = true;
+
   configureFlags = [
     "--enable-cplusplus"
     "--with-libatomic-ops=none"
