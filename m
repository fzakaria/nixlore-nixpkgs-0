From: "azahi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] vcmi: reenable LUA and ERM support
Date: Thu, 25 Dec 2025 04:18:22 +0000
Message-ID: <474005.patch.bb72d7445f7e@nixpkgs.nixlore.dev>
In-Reply-To: <474005@nixpkgs.nixlore.dev>
References: <474005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474005/commits/bb72d7445f7e93f3b2bea934381196401e2c2a65
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vc/vcmi/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/vc/vcmi/package.nix b/pkgs/by-name/vc/vcmi/package.nix
index 9a509c0673bb..666aab9dd202 100644
--- a/pkgs/by-name/vc/vcmi/package.nix
+++ b/pkgs/by-name/vc/vcmi/package.nix
@@ -66,6 +66,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     (lib.cmakeBool "ENABLE_CLIENT" true)
+    (lib.cmakeBool "ENABLE_LUA" true)
+    (lib.cmakeBool "ENABLE_ERM" true)
     (lib.cmakeBool "ENABLE_GOLDMASTER" true)
     (lib.cmakeBool "ENABLE_TEST" false) # Requires nonfree data files.
     (lib.cmakeBool "ENABLE_PCH" false)
