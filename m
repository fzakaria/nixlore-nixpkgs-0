From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fwupd: fix seal check rejecting files on tmpfs
Date: Thu, 09 Jul 2026 08:11:32 +0000
Message-ID: <539855.patch.85fc5a135e84@nixpkgs.nixlore.dev>
In-Reply-To: <539855@nixpkgs.nixlore.dev>
References: <539855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539855/commits/85fc5a135e84136f92c58f1884fe7066fd410db3
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport the upstream fix, to be removed when updating to 2.1.7.
---
 pkgs/by-name/fw/fwupd/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/fw/fwupd/package.nix b/pkgs/by-name/fw/fwupd/package.nix
index f1b00d478d60..734a4f07e844 100644
--- a/pkgs/by-name/fw/fwupd/package.nix
+++ b/pkgs/by-name/fw/fwupd/package.nix
@@ -13,6 +13,7 @@
   unstableGitUpdater,
 
   # fwupd
+  fetchpatch2,
   pkg-config,
   pkgsBuildBuild,
 
@@ -147,6 +148,14 @@ stdenv.mkDerivation (finalAttrs: {
     ./0001-Install-fwupdplugin-to-out.patch
     ./0002-Add-output-for-installed-tests.patch
     ./0003-Add-option-for-installation-sysconfdir.patch
+
+    # The memfd seal check added in 2.1.6 rejects any file on tmpfs, since
+    # F_GET_SEALS also works on tmpfs files on recent kernels.
+    # Remove when updating to 2.1.7.
+    (fetchpatch2 {
+      url = "https://github.com/fwupd/fwupd/commit/c2ff6e0bf9e3fea5b8502ed12fdc9ab604a51518.patch";
+      hash = "sha256-Y8YbECfUGqvpNTlKCLOXgRSIZYO+MsZYIMcMgIQfkIs=";
+    })
   ];
 
   postPatch = ''
