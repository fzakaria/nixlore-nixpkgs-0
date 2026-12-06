From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qbittorrent-nox: migrate to by-name
Date: Sun, 06 Dec 2026 00:44:11 +0000
Message-ID: <598145.patch.46d9d087aaef@nixpkgs.nixlore.dev>
In-Reply-To: <598145@nixpkgs.nixlore.dev>
References: <598145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598145/commits/46d9d087aaefa2f8720cc204df1ceeef99cafb98
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ded120fc24d12c72ff371abd03a7762621e617d8)
---
 pkgs/by-name/qb/qbittorrent-nox/package.nix | 9 +++++++++
 pkgs/top-level/all-packages.nix             | 2 --
 2 files changed, 9 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/qb/qbittorrent-nox/package.nix

diff --git a/pkgs/by-name/qb/qbittorrent-nox/package.nix b/pkgs/by-name/qb/qbittorrent-nox/package.nix
new file mode 100644
index 000000000000..ff8d03db0f8f
--- /dev/null
+++ b/pkgs/by-name/qb/qbittorrent-nox/package.nix
@@ -0,0 +1,9 @@
+{ qbittorrent }:
+
+# nixpkgs-update: no auto update
+(qbittorrent.override { guiSupport = false; }).overrideAttrs (oldAttrs: {
+  meta = oldAttrs.meta // {
+    # Re-anchor meta.position here so nixpkgs-update sees the opt-out above.
+    inherit (oldAttrs.meta) description;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 605a9369b4a3..8812b72bd6b8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8278,8 +8278,6 @@ with pkgs;
   puredata-with-plugins =
     plugins: callPackage ../by-name/pu/puredata/wrapper.nix { inherit plugins; };
 
-  qbittorrent-nox = qbittorrent.override { guiSupport = false; };
-
   qbittorrent-enhanced-nox = qbittorrent-enhanced.override { guiSupport = false; };
 
   qemu-python-utils = python3Packages.toPythonApplication (
