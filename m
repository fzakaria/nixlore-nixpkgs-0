From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/systemd: re-add openssh to manager PATH
Date: Tue, 17 Feb 2026 14:39:12 +0000
Message-ID: <491409.patch.e2b96c6c4e83@nixpkgs.nixlore.dev>
In-Reply-To: <491409@nixpkgs.nixlore.dev>
References: <491409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491409/commits/e2b96c6c4e833d57023b08a3fd0cc5dccd84b9a2
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise systemd-ssh-generator doesn't work.

This can only be removed once
0013-inherit-systemd-environment-when-calling-generators.patch is
dropped.
---
 nixos/modules/system/boot/systemd.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 467a5d04516f..4b7bb1271392 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -713,7 +713,12 @@ in
     systemd.managerEnvironment = {
       # Doesn't contain systemd itself - everything works so it seems to use the compiled-in value for its tools
       # util-linux is needed for the main fsck utility wrapping the fs-specific ones
-      PATH = lib.makeBinPath (config.system.fsPackages ++ [ cfg.package.util-linux ]);
+      PATH = lib.makeBinPath (
+        config.system.fsPackages
+        ++ [ cfg.package.util-linux ]
+        # systemd-ssh-generator needs sshd in PATH
+        ++ lib.optional config.services.openssh.enable config.services.openssh.package
+      );
       LOCALE_ARCHIVE = "/run/current-system/sw/lib/locale/locale-archive";
       TZDIR = "/etc/zoneinfo";
       # If SYSTEMD_UNIT_PATH ends with an empty component (":"), the usual unit load path will be appended to the contents of the variable
