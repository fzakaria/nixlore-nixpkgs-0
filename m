From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/31] p7zip{,-rar}: add release note
Date: Mon, 20 Apr 2026 18:54:12 +0000
Message-ID: <511832.patch.ee44ccf62b20@nixpkgs.nixlore.dev>
In-Reply-To: <511832@nixpkgs.nixlore.dev>
References: <511832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511832/commits/ee44ccf62b20ea859d28334d2187c8e60d2af7d0
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2511.section.md | 3 +++
 nixos/doc/manual/release-notes/rl-2605.section.md | 2 ++
 2 files changed, 5 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index 862b3e88ae86..7c5170c7ad58 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -214,6 +214,9 @@
 
 - `hardware.amdgpu.amdvlk` and the `amdvlk` package have been removed, as they have been deprecated by AMD. These have been replaced with the RADV driver from Mesa, which is enabled by default.
 
+- The non-LTS Forgejo package (`forgejo`) has been updated to 12.0.0. This release contains breaking changes, see the [release blog post](https://forgejo.org/2025-07-release-v12-0/)
+  for all the details and how to ensure smooth upgrades.
+
 - `firezone` has changed how the `Everyone` group behaves. Service Accounts are no longer considered part of `Everyone`.
 
 - `i18n.inputMethod.fcitx5.plasma6Support` has been removed because qt6 is the only one used for fcitx5-configtool now.
diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index 911eb063af97..647a06444182 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -234,6 +234,8 @@ of pulling the upstream container image from Docker Hub. If you want the old beh
 
 - MATE packages have been moved to top level (e.g. if you previously added `pkgs.mate.caja` to `environment.systemPackages`, you will need to change it to `pkgs.caja`).
 
+- `p7zip` has been modified to symlink to `_7zz` instead of it's original source from [p7zip-project/p7zip](https://github.com/p7zip-project/p7zip). This has been done since `p7zip` is no longer the only Linux (and Unix) implementation; `_7zz` is the official 7-zip release and sees more development. Additionally `p7zip` has been dropped by several other distributions.
+
 - `walker` has been updated to 2.0.0+, which is a complete rewrite in rust.
 
   It now requires a running `elephant` application launcher backend service, which can be enabled using the new `services.elephpant.enable`.
