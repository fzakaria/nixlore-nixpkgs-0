From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/18] linux: move `INSTALL_MOD_STRIP` to `installFlags`
Date: Wed, 07 Oct 2026 01:38:34 +0000
Message-ID: <571141.patch.7d4bc611c0cc@nixpkgs.nixlore.dev>
In-Reply-To: <571141@nixpkgs.nixlore.dev>
References: <571141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571141/commits/7d4bc611c0cc4a7c2c667cdeb5e343412139bb0e
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/build.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/build.nix b/pkgs/os-specific/linux/kernel/build.nix
index 97673a1cd1e2..6d0f9d42ff1c 100644
--- a/pkgs/os-specific/linux/kernel/build.nix
+++ b/pkgs/os-specific/linux/kernel/build.nix
@@ -280,7 +280,10 @@ lib.makeOverridable (
         cp -av $3 $4
       ''}"
     ]
-    ++ (optional isModular "INSTALL_MOD_PATH=${placeholder "modules"}")
+    ++ optionals isModular [
+      "INSTALL_MOD_PATH=${placeholder "modules"}"
+      "INSTALL_MOD_STRIP=$(if $(dontStrip),,1)"
+    ]
     ++ optionals buildDTBs [
       "dtbs_install"
       "INSTALL_DTBS_PATH=${placeholder "out"}/dtbs"
@@ -410,9 +413,6 @@ lib.makeOverridable (
       # Installing `constants.py` from `$buildRoot` as it's generated.
       cp scripts/gdb/linux/constants.py $dev/lib/modules/${modDirVersion}/build/scripts/gdb/linux
 
-      if [ -z "''${dontStrip-}" ]; then
-        installFlags+=("INSTALL_MOD_STRIP=1")
-      fi
       make modules_install "''${makeFlags[@]}" "''${installFlags[@]}"
       unlink $modules/lib/modules/${modDirVersion}/build
 
