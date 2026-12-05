From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] ld-audit-search-mod: take the loader name from the expanded dynamic linker
Date: Sat, 05 Dec 2026 16:54:25 +0000
Message-ID: <598019.patch.ca5843c36f27@nixpkgs.nixlore.dev>
In-Reply-To: <598019@nixpkgs.nixlore.dev>
References: <598019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598019/commits/ca5843c36f27b1d70ff968f795cfa561fc8420ea
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ld/ld-audit-search-mod/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ld/ld-audit-search-mod/package.nix b/pkgs/by-name/ld/ld-audit-search-mod/package.nix
index 0f88d156b38a..715d577a519c 100644
--- a/pkgs/by-name/ld/ld-audit-search-mod/package.nix
+++ b/pkgs/by-name/ld/ld-audit-search-mod/package.nix
@@ -27,10 +27,14 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ cmake ];
 
   cmakeFlags = [
-    (lib.cmakeFeature "NIX_RTLD_NAME" (baseNameOf stdenv.cc.bintools.dynamicLinker))
     (lib.cmakeFeature "NIX_STORE_DIR" storeDir)
   ];
 
+  # dynamicLinker can be a shell glob; use the path the wrapper expanded.
+  preConfigure = ''
+    cmakeFlagsArray+=("-DNIX_RTLD_NAME=$(basename "$(< ${stdenv.cc.bintools}/nix-support/dynamic-linker)")")
+  '';
+
   meta = {
     inherit (finalAttrs.src.meta) homepage;
     description = "Audit module that modifies ld.so library search behavior";
