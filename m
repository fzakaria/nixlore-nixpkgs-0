From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] nixVersions.nixComponents_2_31.nix-expr-tests: fix cygwin test
Date: Tue, 30 Sep 2025 16:25:10 +0000
Message-ID: <447520.patch.fa7eec4821fe@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/fa7eec4821fea893b6ee1bb3d3fd04eec34e902c
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nix/modular/src/libexpr-tests/package.nix                   | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/nix/modular/src/libexpr-tests/package.nix b/pkgs/tools/package-management/nix/modular/src/libexpr-tests/package.nix
index 1d5c72928778..02809a64588a 100644
--- a/pkgs/tools/package-management/nix/modular/src/libexpr-tests/package.nix
+++ b/pkgs/tools/package-management/nix/modular/src/libexpr-tests/package.nix
@@ -43,7 +43,7 @@ mkMesonExecutable (finalAttrs: {
             meta.broken = !stdenv.hostPlatform.emulatorAvailable buildPackages;
           }
           (
-            lib.optionalString stdenv.hostPlatform.isWindows ''
+            lib.optionalString (stdenv.hostPlatform.isWindows || stdenv.hostPlatform.isCygwin) ''
               export HOME="$PWD/home-dir"
               mkdir -p "$HOME"
             ''
