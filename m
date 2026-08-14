From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zvbi: fix build with `pkgsLLVM`
Date: Fri, 14 Aug 2026 16:50:07 +0000
Message-ID: <552707.patch.e7f08dd485ec@nixpkgs.nixlore.dev>
In-Reply-To: <552707@nixpkgs.nixlore.dev>
References: <552707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552707/commits/e7f08dd485ec4a689d86e70c9826ad35b299ebf7
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zv/zvbi/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/zv/zvbi/package.nix b/pkgs/by-name/zv/zvbi/package.nix
index 50c58744efab..9a852230c4c6 100644
--- a/pkgs/by-name/zv/zvbi/package.nix
+++ b/pkgs/by-name/zv/zvbi/package.nix
@@ -37,6 +37,10 @@ stdenv.mkDerivation (finalAttrs: {
     libintl
   ];
 
+  env = lib.optionalAttrs (stdenv.hostPlatform.isLinux && stdenv.cc.isClang) {
+    CFLAGS = "-std=gnu17";
+  };
+
   nativeCheckInputs = [
     tzdata
   ];
