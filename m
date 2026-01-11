From: "Majiir Paktu" <majiir@nabaal.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/doc/rl-2605: add UMASK/HOME_MODE backward incompatibility notes
Date: Sun, 11 Jan 2026 20:47:32 +0000
Message-ID: <479143.patch.63a13a49b2c8@nixpkgs.nixlore.dev>
In-Reply-To: <479143@nixpkgs.nixlore.dev>
References: <479143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479143/commits/63a13a49b2c87cd88c44a15e33c981e56eef99ad
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2605.section.md | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index a9385ccb445c..c2b9b200fd46 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -83,6 +83,10 @@ of pulling the upstream container image from Docker Hub. If you want the old beh
 
 - `rocmPackages_6` has been removed. `rocmPackages` has been updated to ROCm 7.x. Out of tree packages may rely on obsolete hipblas APIs or compile time constant warp size and need to be updated.
 
+- The default mode for new files (configured in `security.loginDefs.settings.UMASK`) is now properly applied using `pam_umask`. The default `UMASK` value has been corrected to match the previous effective behavior, which was a mask of `022`. If you previously configured `enableUMask` or added a `pam_umask` rule expecting the previous default mask of `077` to apply, then you need to explicitly configure `UMASK`. If you have not explicitly configured `enableUMask` or added a `pam_umask` rule, no changes are required.
+
+- The mode for new home directories is now configured using `security.loginDefs.settings.HOME_MODE`, and that setting has a default value of `077` matching the previous effective behavior. If you previously configured `UMASK` expecting that setting to also apply to home directories, then you need to explicitly configure `HOME_MODE`. If you have not explicitly configured `UMASK`, no changes are required.
+
 - The Bash implementation of the `nixos-rebuild` program is removed. All switchable systems now use the Python rewrite. Any prior usage of `system.rebuild.enableNg` must now be removed. If you have any outstanding issues with the new implementation, please open an issue on GitHub.
 
 - `services.desktopManager.gnome` no longer installs the Geary e-mail client since it is not part of the GNOME [core applications](https://apps.gnome.org/) list. Geary's position in the default favorite apps section has been replaced by GNOME Text Editor. To keep it installed, add `programs.geary.enable = true;` to your configuration.
