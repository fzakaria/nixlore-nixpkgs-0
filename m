From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 54/61] spidermonkey: drop SDK version workaround patch
Date: Tue, 30 Sep 2025 01:45:40 +0000
Message-ID: <447364.patch.ec30ce8c6530@nixpkgs.nixlore.dev>
In-Reply-To: <447364@nixpkgs.nixlore.dev>
References: <447364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447364/commits/ec30ce8c6530a5f4d965766f2e9206c719468953
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../spidermonkey/140-relax-apple-sdk.patch          | 13 -------------
 .../interpreters/spidermonkey/common.nix            |  2 --
 2 files changed, 15 deletions(-)
 delete mode 100644 pkgs/development/interpreters/spidermonkey/140-relax-apple-sdk.patch

diff --git a/pkgs/development/interpreters/spidermonkey/140-relax-apple-sdk.patch b/pkgs/development/interpreters/spidermonkey/140-relax-apple-sdk.patch
deleted file mode 100644
index c6e28f11be2f..000000000000
--- a/pkgs/development/interpreters/spidermonkey/140-relax-apple-sdk.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/build/moz.configure/toolchain.configure b/build/moz.configure/toolchain.configure
-index 37c00230c853..dd89bea24392 100644
---- a/build/moz.configure/toolchain.configure
-+++ b/build/moz.configure/toolchain.configure
-@@ -233,7 +233,7 @@ with only_when(host_is_osx | target_is_osx):
-     )
- 
-     def mac_sdk_min_version():
--        return "15.5"
-+        return "15.2"
- 
-     @depends(
-         "--with-macos-sdk",
diff --git a/pkgs/development/interpreters/spidermonkey/common.nix b/pkgs/development/interpreters/spidermonkey/common.nix
index d2e542899540..4462bb085472 100644
--- a/pkgs/development/interpreters/spidermonkey/common.nix
+++ b/pkgs/development/interpreters/spidermonkey/common.nix
@@ -68,8 +68,6 @@ stdenv.mkDerivation (finalAttrs: {
         url = "https://src.fedoraproject.org/rpms/mozjs140/raw/49492baa47bc1d7b7d5bc738c4c81b4661302f27/f/9aa8b4b051dd539e0fbd5e08040870b3c712a846.patch";
         hash = "sha256-SsyO5g7wlrxE7y2+VTHfmUDamofeZVqge8fv2y0ZhuU=";
       })
-      # SDK 15.5 is not available in nixpkgs yet
-      ./140-relax-apple-sdk.patch
     ];
 
   nativeBuildInputs = [
