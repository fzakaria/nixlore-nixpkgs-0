From: "eveeifyeve" <88671402+Eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] nim: switch to actually bootstrapped compiler
Date: Thu, 19 Mar 2026 09:45:22 +0000
Message-ID: <501273.patch.5e47e0f60cfa@nixpkgs.nixlore.dev>
In-Reply-To: <501273@nixpkgs.nixlore.dev>
References: <501273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501273/commits/5e47e0f60cfa0626f9aa9d26f4020d6e68b0eb67
X-GitHub-Login: ire4ever1190
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nim-unwrapped/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ni/nim-unwrapped/package.nix b/pkgs/by-name/ni/nim-unwrapped/package.nix
index 2436e4e70707..19b6c3c30e4f 100644
--- a/pkgs/by-name/ni/nim-unwrapped/package.nix
+++ b/pkgs/by-name/ni/nim-unwrapped/package.nix
@@ -120,6 +120,11 @@ stdenv.mkDerivation (finalAttrs: {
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
