From: "Julian Stecklina" <julian.stecklina@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libvirt: fix CVE-2026-61478 and CVE-2026-61477
Date: Tue, 11 Aug 2026 10:09:24 +0000
Message-ID: <551428.patch.fb45cd4fccdc@nixpkgs.nixlore.dev>
In-Reply-To: <551428@nixpkgs.nixlore.dev>
References: <551428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551428/commits/fb45cd4fccdc0404c032288c544a8a1e72908686
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These patches are from the upcoming 12.6 release of libvirt and apply
cleanly.

Fixes: CVE-2026-61478
Fixes: CVE-2026-61477
Not-cherry-picked-because: Unstable is already on newer libvirt versions
---
 pkgs/by-name/li/libvirt/package.nix | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/by-name/li/libvirt/package.nix b/pkgs/by-name/li/libvirt/package.nix
index 31c7a85c1b1f..45bb395d06d0 100644
--- a/pkgs/by-name/li/libvirt/package.nix
+++ b/pkgs/by-name/li/libvirt/package.nix
@@ -10,6 +10,7 @@
   dnsmasq,
   docutils,
   fetchFromGitLab,
+  fetchpatch,
   gettext,
   glib,
   gnutls,
@@ -133,6 +134,25 @@ stdenv.mkDerivation rec {
 
   patches = [
     ./0001-meson-patch-in-an-install-prefix-for-building-on-nix.patch
+
+    # CVE-2026-61478
+    (fetchpatch {
+      url = "https://gitlab.com/libvirt/libvirt/-/commit/68da70aae766c6271b8d3b466374d3cc7d1a8afb.patch";
+      hash = "sha256-praL3I5WOwFwBo/hzm4mcs8POmfmIz+MQEv1XH1OKnw=";
+    })
+    # CVE-2026-61477
+    (fetchpatch {
+      url = "https://gitlab.com/libvirt/libvirt/-/commit/d44836a1dc6771ac22f69755fc69bf730f0eec87.patch";
+      hash = "sha256-8+DB0CANFixxW/Lf+UoqqWDTuBR+YHBQzoH7WKf8Znw=";
+    })
+    (fetchpatch {
+      url = "https://gitlab.com/libvirt/libvirt/-/commit/289ffa796d737a79a4c05d07232ebd75def9a12a.patch";
+      hash = "sha256-S1L4ahib7BMiU5z44mPtdT7Yt+Xx9zB6pVVFSCkLfEg=";
+    })
+    (fetchpatch {
+      url = "https://gitlab.com/libvirt/libvirt/-/commit/cb8974b923e3c40cde96f0c7bceaa638f7f9c72b.patch";
+      hash = "sha256-cAPhjkX2Zb+shuFhKIwNk6N9dzTqiuofBx4fTpA1Bzo=";
+    })
   ]
   ++ lib.optionals enableZfs [
     (replaceVars ./0002-substitute-zfs-and-zpool-commands.patch {
