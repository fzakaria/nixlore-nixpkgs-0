From: "Tristan Gosselin-Hane" <starcraft66@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] kata-runtime: fix config path in installPhase
Date: Sat, 10 Oct 2026 14:03:07 +0000
Message-ID: <572500.patch.008bc52f109e@nixpkgs.nixlore.dev>
In-Reply-To: <572500@nixpkgs.nixlore.dev>
References: <572500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572500/commits/008bc52f109ed7ce4969a15430ecae868c4db134
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kata-runtime/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ka/kata-runtime/package.nix b/pkgs/by-name/ka/kata-runtime/package.nix
index 2d5005c614ba..af1afa232b84 100644
--- a/pkgs/by-name/ka/kata-runtime/package.nix
+++ b/pkgs/by-name/ka/kata-runtime/package.nix
@@ -100,7 +100,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       -e "s!$out/share/kata-containers!${kata-images}/share/kata-containers!" \
       -e "s!^virtio_fs_daemon.*!virtio_fs_daemon=\"${virtiofsd}/bin/virtiofsd\"!" \
       -e "s!^valid_virtio_fs_daemon_paths.*!valid_virtio_fs_daemon_paths=[\"${qemu_kvm}/libexec/virtiofsd\"]!" \
-      "$out/share/defaults/kata-containers/"*.toml
+      "$out/share/defaults/kata-containers/runtime-rs/"configuration-*.toml
 
     runHook postInstall
   '';
