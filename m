From: "eveeifyeve" <88671402+Eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] nim-unwrapped: switch to actually bootstrapped compiler
Date: Thu, 05 Mar 2026 18:24:30 +0000
Message-ID: <496960.patch.eec3e392d186@nixpkgs.nixlore.dev>
In-Reply-To: <496960@nixpkgs.nixlore.dev>
References: <496960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496960/commits/eec3e392d1862d49969beb75dd07a729002b6800
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes nim use a boostrappped compiler.
---
 pkgs/by-name/ni/nim-unwrapped/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ni/nim-unwrapped/package.nix b/pkgs/by-name/ni/nim-unwrapped/package.nix
index 08389b6d9a7c..d22fa8a7e090 100644
--- a/pkgs/by-name/ni/nim-unwrapped/package.nix
+++ b/pkgs/by-name/ni/nim-unwrapped/package.nix
@@ -49,6 +49,11 @@ stdenv.mkDerivation (finalAttrs: {
         pname = "nim-bootstrap";
         inherit (finalAttrs) version src preBuild;
         enableParallelBuilding = true;
+        buildPhase = ''
+          runHook preBuild
+          ./build.sh
+          runHook postBuild
+        '';
         installPhase = ''
           runHook preInstall
           install -Dt $out/bin bin/nim
