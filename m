From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] lvm2: remove udevCheckHook
Date: Sat, 14 Nov 2026 18:16:23 +0000
Message-ID: <588294.patch.552f784be7bf@nixpkgs.nixlore.dev>
In-Reply-To: <588294@nixpkgs.nixlore.dev>
References: <588294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588294/commits/552f784be7bf5fc9eb9e499202762a4f492b3776
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

udevCheckHook depends on systemdMinimal and thus introduces the need for
a third intermediate systemd build. Remove it, to make it easier to
build systemd.
---
 pkgs/os-specific/linux/lvm2/common.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/lvm2/common.nix b/pkgs/os-specific/linux/lvm2/common.nix
index 5a9c206950cb..b5e01cb9a183 100644
--- a/pkgs/os-specific/linux/lvm2/common.nix
+++ b/pkgs/os-specific/linux/lvm2/common.nix
@@ -15,7 +15,8 @@
   enableDmeventd ? false,
   udevSupport ? !stdenv.hostPlatform.isStatic,
   udev,
-  udevCheckHook,
+  # This package should not depend on udevCheckHook as it's in the systemd
+  # closure and would introduce another systemd build.
   onlyLib ? stdenv.hostPlatform.isStatic,
   # Otherwise we have an infinite recursion during static compilation
   enableUtilLinux ? !stdenv.hostPlatform.isStatic,
@@ -52,7 +53,7 @@ stdenv.mkDerivation rec {
 
   strictDeps = true;
 
-  nativeBuildInputs = [ pkg-config ] ++ lib.optionals udevSupport [ udevCheckHook ];
+  nativeBuildInputs = [ pkg-config ];
   buildInputs = [
     libaio
     bash
