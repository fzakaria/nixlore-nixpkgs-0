From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] rdma-core: remove udevCheckHook
Date: Sat, 14 Nov 2026 18:16:21 +0000
Message-ID: <588294.patch.6700a89c7eaf@nixpkgs.nixlore.dev>
In-Reply-To: <588294@nixpkgs.nixlore.dev>
References: <588294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588294/commits/6700a89c7eaf25a724bb1d90978856052a02c60e
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

udevCheckHook depends on systemdMinimal and thus introduces the need for
a third intermediate systemd build. Remove it, to make it easier to
build systemd.
---
 pkgs/by-name/rd/rdma-core/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rd/rdma-core/package.nix b/pkgs/by-name/rd/rdma-core/package.nix
index 515dbc0992e2..5312838bddf6 100644
--- a/pkgs/by-name/rd/rdma-core/package.nix
+++ b/pkgs/by-name/rd/rdma-core/package.nix
@@ -8,7 +8,8 @@
   docutils,
   libnl,
   udev,
-  udevCheckHook,
+  # This package should not depend on udevCheckHook as it's in the systemd
+  # closure and would introduce another systemd build.
   python3,
   perl,
   withManPages ? !stdenv.hostPlatform.isi686,
@@ -40,7 +41,6 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
     pkg-config
     python3
-    udevCheckHook
   ]
   ++ lib.optionals withManPages [
     docutils
