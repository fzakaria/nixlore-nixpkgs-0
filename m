From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/18] linux: move `dtbs_install` to `installTargets`
Date: Wed, 07 Oct 2026 01:38:36 +0000
Message-ID: <571141.patch.f64e61c6941c@nixpkgs.nixlore.dev>
In-Reply-To: <571141@nixpkgs.nixlore.dev>
References: <571141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571141/commits/f64e61c6941cc259bfa7030a58fe25e9f88e77b8
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This keeps targets out of our flags variable.
---
 pkgs/os-specific/linux/kernel/build.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/build.nix b/pkgs/os-specific/linux/kernel/build.nix
index fe0ac3319f5b..5c782584b523 100644
--- a/pkgs/os-specific/linux/kernel/build.nix
+++ b/pkgs/os-specific/linux/kernel/build.nix
@@ -285,7 +285,6 @@ lib.makeOverridable (
       "INSTALL_MOD_STRIP=$(if $(dontStrip),,1)"
     ]
     ++ optionals buildDTBs [
-      "dtbs_install"
       "INSTALL_DTBS_PATH=${placeholder "out"}/dtbs"
     ];
 
@@ -526,7 +525,8 @@ lib.makeOverridable (
           "install"
       )
     ]
-    ++ lib.optionals isModular [ "modules_install" ];
+    ++ lib.optionals isModular [ "modules_install" ]
+    ++ lib.optionals buildDTBs [ "dtbs_install" ];
 
     karch = stdenv.hostPlatform.linuxArch;
 
