From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/18] linux: move `modules_install` to `installTargets`
Date: Wed, 07 Oct 2026 01:38:35 +0000
Message-ID: <571141.patch.4283026e6fd4@nixpkgs.nixlore.dev>
In-Reply-To: <571141@nixpkgs.nixlore.dev>
References: <571141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571141/commits/4283026e6fd4d9c49ede2a9ea89a46cb45ecf8eb
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There’s no reason to run this separately.
---
 pkgs/os-specific/linux/kernel/build.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/build.nix b/pkgs/os-specific/linux/kernel/build.nix
index 6d0f9d42ff1c..fe0ac3319f5b 100644
--- a/pkgs/os-specific/linux/kernel/build.nix
+++ b/pkgs/os-specific/linux/kernel/build.nix
@@ -413,7 +413,6 @@ lib.makeOverridable (
       # Installing `constants.py` from `$buildRoot` as it's generated.
       cp scripts/gdb/linux/constants.py $dev/lib/modules/${modDirVersion}/build/scripts/gdb/linux
 
-      make modules_install "''${makeFlags[@]}" "''${installFlags[@]}"
       unlink $modules/lib/modules/${modDirVersion}/build
 
       mkdir -p $dev/lib/modules/${modDirVersion}/{build,source}
@@ -526,7 +525,8 @@ lib.makeOverridable (
         else
           "install"
       )
-    ];
+    ]
+    ++ lib.optionals isModular [ "modules_install" ];
 
     karch = stdenv.hostPlatform.linuxArch;
 
