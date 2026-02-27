From: "andre4ik3" <andre4ik3@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libvirt-dbus: use libvirtd group instead of libvirt
Date: Fri, 27 Feb 2026 21:55:02 +0000
Message-ID: <494986.patch.6aa914de8e1d@nixpkgs.nixlore.dev>
In-Reply-To: <494986@nixpkgs.nixlore.dev>
References: <494986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494986/commits/6aa914de8e1d33e95aedc4ff9671fd310e706b96
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS uses the `libvirtd` group instead of `libvirt`, so the policy to
allow non-root users access to the D-Bus interface fails.
---
 pkgs/by-name/li/libvirt-dbus/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/li/libvirt-dbus/package.nix b/pkgs/by-name/li/libvirt-dbus/package.nix
index fae5d412b5ef..832f0d4de8cf 100644
--- a/pkgs/by-name/li/libvirt-dbus/package.nix
+++ b/pkgs/by-name/li/libvirt-dbus/package.nix
@@ -36,6 +36,9 @@ stdenv.mkDerivation (finalAttrs: {
 
     substituteInPlace "data/session/meson.build" \
       --replace-fail ": systemd_user_unit_dir" ": '$out/lib/systemd/user'"
+
+    substituteInPlace "data/system/org.libvirt.conf.in" \
+      --replace-fail 'group="libvirt"' 'group="libvirtd"'
   '';
 
   nativeBuildInputs = [
