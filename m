From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Revert "overlayfs: Use depends"
Date: Sat, 18 Jul 2026 20:47:40 +0000
Message-ID: <543316.patch.3e8fcac731d6@nixpkgs.nixlore.dev>
In-Reply-To: <543316@nixpkgs.nixlore.dev>
References: <543316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543316/commits/3e8fcac731d6c083ed7f7a3c0f73d33ddf1122e6
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 160ff9ff9c288af97c022d1c187a150111d570c3.

This does not work since the introduction of `useStage1BaseDirectories`,
because `depends` *always* introduces the `/syroot` prefix. No point in
adding another option for non-sysroot `depends` when that does not offer
a simpler interface to users than just being explicit with
`x-systemd.requires-mounts-for=`.
---
 nixos/modules/tasks/filesystems/overlayfs.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/tasks/filesystems/overlayfs.nix b/nixos/modules/tasks/filesystems/overlayfs.nix
index 7a2ddab96dca..1ae8863faf18 100644
--- a/nixos/modules/tasks/filesystems/overlayfs.nix
+++ b/nixos/modules/tasks/filesystems/overlayfs.nix
@@ -113,13 +113,6 @@ let
       config = lib.mkIf (config.overlay.lowerdir != null) {
         fsType = "overlay";
         device = lib.mkDefault "overlay";
-        depends = map (x: "${x}") (
-          config.overlay.lowerdir
-          ++ lib.optionals (config.overlay.upperdir != null) [
-            config.overlay.upperdir
-            config.overlay.workdir
-          ]
-        );
 
         options =
           let
@@ -135,7 +128,8 @@ let
           ++ lib.optionals (config.overlay.upperdir != null) [
             "upperdir=${upperdir}"
             "workdir=${workdir}"
-          ];
+          ]
+          ++ (map (s: "x-systemd.requires-mounts-for=${s}") lowerdir);
       };
     };
 in
