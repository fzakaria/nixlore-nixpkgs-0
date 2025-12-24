From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] duktape: fix for structuredAttrs
Date: Wed, 24 Dec 2025 18:46:18 +0000
Message-ID: <473906.patch.c57a7ee43f9b@nixpkgs.nixlore.dev>
In-Reply-To: <473906@nixpkgs.nixlore.dev>
References: <473906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473906/commits/c57a7ee43f9bd5e325df94a99ecb497595b1475d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this change the build succees, but packages that use the library
can run into linking issues (e.g. qt6declarative).
---
 pkgs/by-name/du/duktape/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/du/duktape/package.nix b/pkgs/by-name/du/duktape/package.nix
index 21649033a5e2..31a733872abb 100644
--- a/pkgs/by-name/du/duktape/package.nix
+++ b/pkgs/by-name/du/duktape/package.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   # https://github.com/svaarala/duktape/issues/2464
-  LDFLAGS = [ "-lm" ];
+  env.LDFLAGS = "-lm";
 
   nativeBuildInputs = [
     validatePkgConfig
