From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_05/23]_spirv-llvm-translator:_drop_versions_for_LLVM_14?= =?utf-8?q?=E2=80=9317?=
Date: Thu, 04 Sep 2025 23:24:11 +0000
Message-ID: <440273.patch.21edf6c14703@nixpkgs.nixlore.dev>
In-Reply-To: <440273@nixpkgs.nixlore.dev>
References: <440273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440273/commits/21edf6c14703053c7696802fe6c49044e286735f
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sp/spirv-llvm-translator/package.nix      | 30 ++-----------------
 1 file changed, 2 insertions(+), 28 deletions(-)

diff --git a/pkgs/by-name/sp/spirv-llvm-translator/package.nix b/pkgs/by-name/sp/spirv-llvm-translator/package.nix
index 603c99035382..6689cd7caa60 100644
--- a/pkgs/by-name/sp/spirv-llvm-translator/package.nix
+++ b/pkgs/by-name/sp/spirv-llvm-translator/package.nix
@@ -36,26 +36,6 @@ let
       rev = "v${version}";
       hash = "sha256-rt3RTZut41uDEh0YmpOzH3sOezeEVWtAIGMKCHLSJBw=";
     };
-    "17" = rec {
-      version = "17.0.15";
-      rev = "v${version}";
-      hash = "sha256-ETpTQYMMApECDfuRY87HrO/PUxZ13x9dBRJ3ychslUI=";
-    };
-    "16" = rec {
-      version = "16.0.15";
-      rev = "v${version}";
-      hash = "sha256-30i73tGl+1KlP92XA0uxdMTydd9EtaQ4SZ0W1kdm1fQ=";
-    };
-    "15" = rec {
-      version = "15.0.15";
-      rev = "v${version}";
-      hash = "sha256-kFVDS+qwoG1AXrZ8LytoiLVbZkTGR9sO+Wrq3VGgWNQ=";
-    };
-    "14" = rec {
-      version = "14.0.14";
-      rev = "v${version}";
-      hash = "sha256-PW+5w93omLYPZXjRtU4BNY2ztZ86pcjgUQZkrktMq+4=";
-    };
   };
 
   branch = versions."${llvmMajor}" or (throw "Incompatible LLVM version ${llvmMajor}");
@@ -70,14 +50,8 @@ stdenv.mkDerivation {
     inherit (branch) rev hash;
   };
 
-  patches = lib.optionals (llvmMajor == "14") [
-    (fetchpatch {
-      # tries to install llvm-spirv into llvm nix store path
-      url = "https://github.com/KhronosGroup/SPIRV-LLVM-Translator/commit/cce9a2f130070d799000cac42fe24789d2b777ab.patch";
-      revert = true;
-      hash = "sha256-GbFacttZRDCgA0jkUoFA4/B3EDn3etweKvM09OwICJ8=";
-    })
-  ];
+  # TODO: Remove.
+  patches = [ ];
 
   nativeBuildInputs = [
     pkg-config
