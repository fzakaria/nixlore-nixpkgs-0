From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vcmi: fix build with GCC 15
Date: Tue, 05 May 2026 06:06:53 +0000
Message-ID: <516751.patch.c229b36494ab@nixpkgs.nixlore.dev>
In-Reply-To: <516751@nixpkgs.nixlore.dev>
References: <516751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516751/commits/c229b36494ab0a3c224a62f0a83194423f37af52
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vc/vcmi/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/vc/vcmi/package.nix b/pkgs/by-name/vc/vcmi/package.nix
index a805655ac767..521c34ddb7cd 100644
--- a/pkgs/by-name/vc/vcmi/package.nix
+++ b/pkgs/by-name/vc/vcmi/package.nix
@@ -66,6 +66,9 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optional enableMMAI onnxruntime;
 
+  # GCC 15 ICE in -Wmismatched-tags diagnostic during template specialisation lookup
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isGNU "-Wno-mismatched-tags";
+
   cmakeFlags = [
     (lib.cmakeBool "ENABLE_CLIENT" true)
     (lib.cmakeBool "ENABLE_LUA" true)
