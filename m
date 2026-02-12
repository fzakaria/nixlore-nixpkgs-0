From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/36] nix-weather: move env variable(s) into env for structuredAttrs
Date: Thu, 12 Feb 2026 10:22:13 +0000
Message-ID: <489749.patch.04c5c30b6e31@nixpkgs.nixlore.dev>
In-Reply-To: <489749@nixpkgs.nixlore.dev>
References: <489749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489749/commits/04c5c30b6e31ee0a3bfb1cc7d45e6e2b7a3c170e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-weather/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nix-weather/package.nix b/pkgs/by-name/ni/nix-weather/package.nix
index 3f6aa492a66b..00f904a9144d 100644
--- a/pkgs/by-name/ni/nix-weather/package.nix
+++ b/pkgs/by-name/ni/nix-weather/package.nix
@@ -41,7 +41,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   # This is where `build.rs` puts manpages
-  MAN_OUT = "./man";
+  env.MAN_OUT = "./man";
 
   postInstall = ''
     cd crates/nix-weather
