From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rbdoom-3-bfg: fix build with GCC 16
Date: Sat, 10 Oct 2026 00:40:15 +0000
Message-ID: <572296.patch.24593ee3a600@nixpkgs.nixlore.dev>
In-Reply-To: <572296@nixpkgs.nixlore.dev>
References: <572296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572296/commits/24593ee3a6008882e2e96ce38c8214a480faaa9d
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rb/rbdoom-3-bfg/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/rb/rbdoom-3-bfg/package.nix b/pkgs/by-name/rb/rbdoom-3-bfg/package.nix
index 67467b8ede94..54dce8157315 100644
--- a/pkgs/by-name/rb/rbdoom-3-bfg/package.nix
+++ b/pkgs/by-name/rb/rbdoom-3-bfg/package.nix
@@ -55,6 +55,8 @@ stdenv.mkDerivation (finalAttrs: {
     "-DUSE_SYSTEM_ZLIB=ON"
   ];
 
+  buildFlags = [ "RBDoom3BFG" ];
+
   # it caused build failure
   hardeningDisable = [ "fortify3" ];
 
