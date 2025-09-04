From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/23] oclgrind: drop
Date: Thu, 04 Sep 2025 23:24:14 +0000
Message-ID: <440273.patch.e3e2e3013794@nixpkgs.nixlore.dev>
In-Reply-To: <440273@nixpkgs.nixlore.dev>
References: <440273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440273/commits/e3e2e3013794c201d08fae73f197a3b9530b21bc
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/oclgrind/package.nix | 42 ----------------------------
 pkgs/top-level/aliases.nix           |  1 +
 2 files changed, 1 insertion(+), 42 deletions(-)
 delete mode 100644 pkgs/by-name/oc/oclgrind/package.nix

diff --git a/pkgs/by-name/oc/oclgrind/package.nix b/pkgs/by-name/oc/oclgrind/package.nix
deleted file mode 100644
index 4e21f36a6652..000000000000
--- a/pkgs/by-name/oc/oclgrind/package.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  llvmPackages_13,
-  readline,
-  python3,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "oclgrind";
-  version = "21.10";
-
-  src = fetchFromGitHub {
-    owner = "jrprice";
-    repo = "oclgrind";
-    rev = "v${version}";
-    sha256 = "sha256-DGCF7X2rPV1w9guxg2bMylRirXQgez24sG7Unlct3ow=";
-  };
-
-  nativeBuildInputs = [ cmake ];
-  nativeCheckInputs = [ python3 ];
-  buildInputs = [
-    llvmPackages_13.llvm
-    llvmPackages_13.clang-unwrapped
-    readline
-  ];
-
-  cmakeFlags = [
-    "-DCLANG_ROOT=${llvmPackages_13.clang-unwrapped}"
-    (lib.cmakeBool "CMAKE_SKIP_RPATH" true)
-  ];
-
-  meta = with lib; {
-    description = "OpenCL device simulator and debugger";
-    homepage = "https://github.com/jrprice/oclgrind";
-    license = licenses.bsd3;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ athas ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index e5e5252b7911..4591754e977b 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1800,6 +1800,7 @@ mapAliases {
   oauth2_proxy = throw "'oauth2_proxy' has been renamed to/replaced by 'oauth2-proxy'"; # Converted to throw 2024-10-17
   obliv-c = throw "obliv-c has been removed from Nixpkgs, as it has been unmaintained upstream for 4 years and does not build with supported GCC versions"; # Added 2025-08-18
   ocis-bin = throw "ocis-bin has been renamed to ocis_5-bin'. Future major.minor versions will be made available as separate packages"; # Added 2025-03-30
+  oclgrind = throw "oclgrind has been removed, as it does not build with supported LLVM versions"; # Added 2025-08-10
   odoo15 = throw "odoo15 has been removed from nixpkgs as it is unsupported; migrate to a newer version of odoo"; # Added 2025-05-06
   offrss = throw "offrss has been removed due to lack of upstream maintenance; consider using another rss reader"; # Added 2025-06-01
   oil = lib.warnOnInstantiate "Oil has been replaced with the faster native C++ version and renamed to 'oils-for-unix'. See also https://github.com/oils-for-unix/oils/wiki/Oils-Deployments" oils-for-unix; # Added 2024-10-22
