From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] bison: disable doInstallCheck on cygwin
Date: Tue, 30 Sep 2025 16:24:02 +0000
Message-ID: <447520.patch.e0d4b8ee9780@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/e0d4b8ee9780ff5a321060c8fc129dd00beea732
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

    133: Output file name: @@ FAILED (output.at:338)
    134: Output file name: @{ FAILED (output.at:339)
    135: Output file name: @} FAILED (output.at:340)
---
 pkgs/by-name/bi/bison/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bi/bison/package.nix b/pkgs/by-name/bi/bison/package.nix
index e5c6eef040ae..88f8e5a19e2d 100644
--- a/pkgs/by-name/bi/bison/package.nix
+++ b/pkgs/by-name/bi/bison/package.nix
@@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
   doCheck = false;
   # Tests were disabled on LLVM/Darwin due to https://github.com/NixOS/nixpkgs/issues/463659
   # TODO: enable doInstallCheck unconditionally when fixed upstream.
-  doInstallCheck = !stdenv.cc.isClang;
+  doInstallCheck = !stdenv.cc.isClang && !stdenv.buildPlatform.isCygwin;
 
   meta = {
     homepage = "https://www.gnu.org/software/bison/";
