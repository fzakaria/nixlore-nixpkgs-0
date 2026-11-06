From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rio: fix darwin build
Date: Fri, 06 Nov 2026 14:58:46 +0000
Message-ID: <584042.patch.8fa2aebdcb2d@nixpkgs.nixlore.dev>
In-Reply-To: <584042@nixpkgs.nixlore.dev>
References: <584042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584042/commits/8fa2aebdcb2df06901e359aaf3bc08cb82676aaa
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pkg-config also needs to be available on darwin to discover oniguruma.

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ri/rio/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ri/rio/package.nix b/pkgs/by-name/ri/rio/package.nix
index 4471f4e5620c..a004778a34a1 100644
--- a/pkgs/by-name/ri/rio/package.nix
+++ b/pkgs/by-name/ri/rio/package.nix
@@ -65,13 +65,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [
     rustPlatform.bindgenHook
+    pkg-config
     ncurses
     scdoc
     installShellFiles
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     cmake
-    pkg-config
     autoPatchelfHook
     shaderc
   ];
