From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/xdg.directories: enable by defauly on stateVersion >= 27.05
Date: Sun, 08 Nov 2026 12:47:32 +0000
Message-ID: <584936.patch.4e1dd6206bb7@nixpkgs.nixlore.dev>
In-Reply-To: <584936@nixpkgs.nixlore.dev>
References: <584936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584936/commits/4e1dd6206bb7d7fb76bb6f2a7b9a2bff4cc19b24
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2705.section.md | 5 +++++
 nixos/modules/config/xdg/directories.nix          | 3 ++-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index f5dfe90c7fbb..541e052c7d8c 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -20,6 +20,11 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- `xdg.directories.enable` now defaults to `true` on `system.stateVersion >= 27.05`, which will cause `$XDG_CACHE_HOME`, `$XDG_CONFIG_HOME`, `$XDG_DATA_HOME`, and `$XDG_STATE_HOME` environment variables to be set to the values that should be used as a fallback if the variables are not set, as per [XDG Base Directory specification](https://specifications.freedesktop.org/basedir-spec/latest/).
+  Theoretically, this should have no effect on compliant applications, but some applications only comply when they see those variables set, and otherwise just spam into the `$HOME` directory.
+  This is wrong, but, hopefully, those applications at least know to *not* ignore their old files/directories in `$HOME` if those already exist.
+  Otherwise, some breakage is going to happen.
+
 - The `boot.loader.refind` module and the `refind` package have been removed because upstream rEFInd was unmaintained.
 
 - `runc` was removed from the default runtime list of `podman`. To keep the previous behavior, set `virtualisation.podman.extraRuntimes = [ pkgs.runc ]`.
diff --git a/nixos/modules/config/xdg/directories.nix b/nixos/modules/config/xdg/directories.nix
index d264d6843778..49b187c78a53 100644
--- a/nixos/modules/config/xdg/directories.nix
+++ b/nixos/modules/config/xdg/directories.nix
@@ -18,7 +18,8 @@
       {
         enable = lib.mkOption {
           type = lib.types.bool;
-          default = false;
+          default = lib.versionAtLeast config.system.stateVersion "27.05";
+          defaultText = lib.literalExpression ''lib.versionAtLeast config.system.stateVersion "27.05"'';
           description = ''
             Whether to define environment variables for some directories from
             [XDG Base Directory specification](https://specifications.freedesktop.org/basedir-spec/latest/).
