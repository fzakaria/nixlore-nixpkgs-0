From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/25] sailsd: move env variable(s) into env for structuredAttrs
Date: Fri, 13 Feb 2026 11:02:17 +0000
Message-ID: <490081.patch.1c26a0af2e41@nixpkgs.nixlore.dev>
In-Reply-To: <490081@nixpkgs.nixlore.dev>
References: <490081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490081/commits/1c26a0af2e4127742c5d7dc16e570653dd049602
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sailsd/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sa/sailsd/package.nix b/pkgs/by-name/sa/sailsd/package.nix
index f8245fb6e6aa..8b677c624364 100644
--- a/pkgs/by-name/sa/sailsd/package.nix
+++ b/pkgs/by-name/sa/sailsd/package.nix
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
     libsailing
   ];
 
-  INSTALL_PATH = "$(out)";
+  env.INSTALL_PATH = "$(out)";
 
   postUnpack = ''
     rmdir $sourceRoot/libsailing
