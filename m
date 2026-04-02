From: "Dmitry Ivankov" <boltzmannrain@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] verible: update bazel_7 deps fod
Date: Thu, 02 Apr 2026 19:50:06 +0000
Message-ID: <506108.patch.d7213361ac10@nixpkgs.nixlore.dev>
In-Reply-To: <506108@nixpkgs.nixlore.dev>
References: <506108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506108/commits/d7213361ac1070cce8e51d3c8538777b80447b51
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/verible/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ve/verible/package.nix b/pkgs/by-name/ve/verible/package.nix
index 591a1bb09759..ad9d5105fe04 100644
--- a/pkgs/by-name/ve/verible/package.nix
+++ b/pkgs/by-name/ve/verible/package.nix
@@ -54,15 +54,17 @@ buildBazelPackage {
     "file://${registry}"
   ];
 
+  USE_BAZEL_VERSION = bazel_7.version;
+
   fetchAttrs = {
     preInstall = ''
       rm -rf $bazelOut/external/rules_shell~~sh_configure~local_config_shell
     '';
     hash =
       {
-        aarch64-linux = "sha256-KsXrwRIiCft/WaT0uj28gOj5ahhTKxcaiosbY7Mo3JY=";
-        x86_64-linux = "sha256-X7/W2iOTXruRO2wx9J5tGYvy2IuZ6mXiRAmUI5Eq9Vc=";
-        aarch64-darwin = "sha256-Zn22un/KaHdTEA/ucaentR7t/krmnZQk3A+jfbPVYnA=";
+        aarch64-linux = "sha256-gO1VBsgzDlGPPrEPM0ATJj6kpvCngwhANWbjTNMrRJQ=";
+        x86_64-linux = "sha256-BW0oechYY3v+dZgST1i0U65D1vcpIcBEEH86tp/nljI=";
+        aarch64-darwin = lib.fakeHash; # "sha256-Zn22un/KaHdTEA/ucaentR7t/krmnZQk3A+jfbPVYnA=";
       }
       .${system} or (throw "No hash for system: ${system}");
   };
