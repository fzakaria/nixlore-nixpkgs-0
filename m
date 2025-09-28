From: "Sami Liedes" <sami.liedes@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencascade-occt: move NIX_CFLAGS_COMPILE inside env
Date: Sun, 28 Sep 2025 06:17:57 +0000
Message-ID: <446835.patch.75ddeb60b34b@nixpkgs.nixlore.dev>
In-Reply-To: <446835@nixpkgs.nixlore.dev>
References: <446835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446835/commits/75ddeb60b34ba18deafd034cd8460fbf353cd498
X-GitHub-Login: sliedes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes stdenv wrappers that add to NIX_CFLAGS_COMPILE.

For example, if we replace `stdenv` with `stdenv.withCFlags [ "-g" ]`
(just an example), having it directly in the derivation gives this
error:

   error: The `env` attribute set cannot contain any attributes passed
   to derivation. The following attributes are overlapping:

  - NIX_CFLAGS_COMPILE: in `env`: " -g"; in derivation arguments:
    [ "-fpermissive" ]
---
 pkgs/by-name/op/opencascade-occt/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/opencascade-occt/package.nix b/pkgs/by-name/op/opencascade-occt/package.nix
index 5e0edc8a9ade..495647be6f5d 100644
--- a/pkgs/by-name/op/opencascade-occt/package.nix
+++ b/pkgs/by-name/op/opencascade-occt/package.nix
@@ -60,7 +60,7 @@ stdenv.mkDerivation rec {
   ]
   ++ lib.optional withVtk vtk;
 
-  NIX_CFLAGS_COMPILE = [ "-fpermissive" ];
+  env.NIX_CFLAGS_COMPILE = "-fpermissive";
   cmakeFlags = [
     (lib.cmakeBool "USE_RAPIDJSON" true)
     # Enable exception handling for release builds.
