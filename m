From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dezoomify-rs: fix build with system zstd on Darwin
Date: Sat, 14 Nov 2026 02:45:34 +0000
Message-ID: <587939.patch.fab0e14ac85c@nixpkgs.nixlore.dev>
In-Reply-To: <587939@nixpkgs.nixlore.dev>
References: <587939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587939/commits/fab0e14ac85cba46ec25b353867bef9ba6bd5cf4
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin also needs pkg-config to look up zstd [1].

[1]: https://hydra.nixos.org/build/352362289

ZHF: #584347
---
 pkgs/by-name/de/dezoomify-rs/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/de/dezoomify-rs/package.nix b/pkgs/by-name/de/dezoomify-rs/package.nix
index 2bd9932f54f1..c2775d76fde5 100644
--- a/pkgs/by-name/de/dezoomify-rs/package.nix
+++ b/pkgs/by-name/de/dezoomify-rs/package.nix
@@ -23,7 +23,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-Qj+qJvCk77hDw1bNgITETONZPGuFkcVJ+rzmeJGgVAs=";
   };
 
-  nativeBuildInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [
+  nativeBuildInputs = [
     pkg-config
   ];
 
