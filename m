From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] spidermonkey_140: relax SDK requirements for darwin
Date: Wed, 27 Aug 2025 04:33:37 +0000
Message-ID: <437382.patch.2dfb14a85a8d@nixpkgs.nixlore.dev>
In-Reply-To: <437382@nixpkgs.nixlore.dev>
References: <437382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437382/commits/2dfb14a85a8de21c7221aa364785cf5598664171
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream wants SDK 15.5, we only have 15.2, but that works fine.
---
 .../spidermonkey/140-relax-apple-sdk.patch          | 13 +++++++++++++
 .../interpreters/spidermonkey/common.nix            |  3 +++
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/development/interpreters/spidermonkey/140-relax-apple-sdk.patch

diff --git a/pkgs/development/interpreters/spidermonkey/140-relax-apple-sdk.patch b/pkgs/development/interpreters/spidermonkey/140-relax-apple-sdk.patch
new file mode 100644
index 000000000000..c6e28f11be2f
--- /dev/null
+++ b/pkgs/development/interpreters/spidermonkey/140-relax-apple-sdk.patch
@@ -0,0 +1,13 @@
+diff --git a/build/moz.configure/toolchain.configure b/build/moz.configure/toolchain.configure
+index 37c00230c853..dd89bea24392 100644
+--- a/build/moz.configure/toolchain.configure
++++ b/build/moz.configure/toolchain.configure
+@@ -233,7 +233,7 @@ with only_when(host_is_osx | target_is_osx):
+     )
+ 
+     def mac_sdk_min_version():
+-        return "15.5"
++        return "15.2"
+ 
+     @depends(
+         "--with-macos-sdk",
diff --git a/pkgs/development/interpreters/spidermonkey/common.nix b/pkgs/development/interpreters/spidermonkey/common.nix
index beaf34f90777..c0279b7feac3 100644
--- a/pkgs/development/interpreters/spidermonkey/common.nix
+++ b/pkgs/development/interpreters/spidermonkey/common.nix
@@ -68,6 +68,9 @@ stdenv.mkDerivation (finalAttrs: {
         url = "https://src.fedoraproject.org/rpms/mozjs140/raw/49492baa47bc1d7b7d5bc738c4c81b4661302f27/f/9aa8b4b051dd539e0fbd5e08040870b3c712a846.patch";
         hash = "sha256-SsyO5g7wlrxE7y2+VTHfmUDamofeZVqge8fv2y0ZhuU=";
       })
+    ]
+    ++ lib.optionals (lib.versionAtLeast version "140" && stdenv.hostPlatform.isDarwin) [
+      ./140-relax-apple-sdk.patch
     ];
 
   nativeBuildInputs = [
