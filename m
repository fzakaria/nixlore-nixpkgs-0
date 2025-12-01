From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alacritty-graphics: fix version check, move suffix to pname
Date: Mon, 01 Dec 2025 13:58:02 +0000
Message-ID: <466823.patch.a782d057eebf@nixpkgs.nixlore.dev>
In-Reply-To: <466823@nixpkgs.nixlore.dev>
References: <466823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466823/commits/a782d057eebfe101b3646d2a286becdc3498ff22
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alacritty/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/al/alacritty/package.nix b/pkgs/by-name/al/alacritty/package.nix
index a755e04092ef..1614c54183c7 100644
--- a/pkgs/by-name/al/alacritty/package.nix
+++ b/pkgs/by-name/al/alacritty/package.nix
@@ -44,8 +44,8 @@ let
   ];
 in
 rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "alacritty";
-  version = if !withGraphics then "0.16.1" else "0.16.1-graphics";
+  pname = "alacritty${lib.optionalString withGraphics "-graphics"}";
+  version = "0.16.1";
 
   src =
     # by default we want the official package
@@ -61,7 +61,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       fetchFromGitHub {
         owner = "ayosec";
         repo = "alacritty";
-        tag = "v${finalAttrs.version}";
+        tag = "v${finalAttrs.version}-graphics";
         hash = "sha256-e+o0GLy05qXEY4T57dCuqhukTKBSm1WIHzPUV8uswRI=";
       };
 
