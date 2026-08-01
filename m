From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yosys: add slang support
Date: Sat, 01 Aug 2026 15:20:59 +0000
Message-ID: <548109.patch.f160542b8d45@nixpkgs.nixlore.dev>
In-Reply-To: <548109@nixpkgs.nixlore.dev>
References: <548109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548109/commits/f160542b8d4574d5962a8af2232add2e536a05ac
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yo/yosys/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/yo/yosys/package.nix b/pkgs/by-name/yo/yosys/package.nix
index 042b9b49d5f4..ba16eb81928d 100644
--- a/pkgs/by-name/yo/yosys/package.nix
+++ b/pkgs/by-name/yo/yosys/package.nix
@@ -16,6 +16,7 @@
   libffi,
   readline,
   tcl,
+  sv-lang,
   zlib,
 
   # tests
@@ -112,6 +113,7 @@ stdenv.mkDerivation (finalAttrs: {
     libffi
     readline
     tcl
+    sv-lang
     zlib
   ]
   ++ lib.optionals enablePython [
@@ -121,8 +123,6 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     (lib.cmakeBool "YOSYS_SKIP_ABC_SUBMODULE_CHECK" true)
     (lib.cmakeFeature "YOSYS_CHECKOUT_INFO" "v${finalAttrs.version}")
-    # slang is not packaged yet.
-    (lib.cmakeBool "YOSYS_WITHOUT_SLANG" true)
     (lib.cmakeBool "YOSYS_WITH_PYTHON" enablePython)
   ]
   ++ lib.optionals enablePython [
