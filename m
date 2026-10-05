From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] fixup! nixos/wrappers: migrate to overlayfs
Date: Mon, 05 Oct 2026 16:31:15 +0000
Message-ID: <570566.patch.c51c49ccf7cf@nixpkgs.nixlore.dev>
In-Reply-To: <570566@nixpkgs.nixlore.dev>
References: <570566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570566/commits/c51c49ccf7cf76e62cbe46f12f32348ed1f43993
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/wrappers/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/security/wrappers/default.nix b/nixos/modules/security/wrappers/default.nix
index 801f862bec2a..8af1be86eb30 100644
--- a/nixos/modules/security/wrappers/default.nix
+++ b/nixos/modules/security/wrappers/default.nix
@@ -310,7 +310,7 @@ in
         ${lib.concatStringsSep "\n" mkWrappedPrograms}
 
         wrapperDir=$(mktemp --directory --tmpdir="${parentWrapperDir}" wrappers.XXXXXXXXXX)
-        ${lib.getExe' pkgs.util-linux.mount "mount"} -t overlay overlay -o "lowerdir=$metaWrapperDir::${builtins.storeDir},ro" "$wrapperDir"
+        ${lib.getExe' pkgs.util-linux.mount "mount"} -t overlay overlay -o "lowerdir=$metaWrapperDir::${builtins.storeDir},ro,metacopy=on,redirect_dir=on" "$wrapperDir"
         ${lib.getExe' pkgs.util-linux.mount "umount"} "$metaWrapperDir" # overlayfs will keep the FD alive until it gets unmounted on switch/shutdown
         rm --dir "$metaWrapperDir"
 
