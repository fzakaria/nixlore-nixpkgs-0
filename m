From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] programs/ioquake3: fix execution in non-writeable store path
Date: Tue, 04 Aug 2026 06:59:47 +0000
Message-ID: <549043.patch.fbbe54982f9a@nixpkgs.nixlore.dev>
In-Reply-To: <549043@nixpkgs.nixlore.dev>
References: <549043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549043/commits/fbbe54982f9a4b272b9c2daebaae10ade9501731
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/ioquake3.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/ioquake3.nix b/nixos/modules/programs/ioquake3.nix
index ab5dac9c8a96..fed79f56d2fa 100644
--- a/nixos/modules/programs/ioquake3.nix
+++ b/nixos/modules/programs/ioquake3.nix
@@ -30,7 +30,7 @@ let
     postBuild = ''
       makeBinaryWrapper ${lib.getExe cfg.package} \
         $out/bin/${baseNameOf (lib.getExe cfg.package)} \
-        --add-flags "+set fs_basepath ${cfg.baseq3} +set fs_cdpath ${fsBasepath} +exec settings.cfg"
+        --add-flags "+set fs_basepath ${cfg.baseq3} +set fs_homepath ${fsBasepath} +exec settings.cfg"
     '';
 
     meta.mainProgram = baseNameOf (lib.getExe cfg.package);
