From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] ome_zarr: migrate to by-name
Date: Sat, 17 Oct 2026 11:38:05 +0000
Message-ID: <575218.patch.5c4747348b61@nixpkgs.nixlore.dev>
In-Reply-To: <575218@nixpkgs.nixlore.dev>
References: <575218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575218/commits/5c4747348b6160adf4618a08610b03bc5004d910
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/om/ome_zarr/package.nix | 1 +
 pkgs/top-level/all-packages.nix      | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/om/ome_zarr/package.nix

diff --git a/pkgs/by-name/om/ome_zarr/package.nix b/pkgs/by-name/om/ome_zarr/package.nix
new file mode 100644
index 000000000000..9bc1413da053
--- /dev/null
+++ b/pkgs/by-name/om/ome_zarr/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.ome-zarr
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 949c0923b6ac..06027483a909 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2282,8 +2282,6 @@ with pkgs;
   # ntfsprogs are merged into ntfs-3g
   ntfsprogs = pkgs.ntfs3g;
 
-  ome_zarr = with python3Packages; toPythonApplication ome-zarr;
-
   ophcrack-cli = ophcrack.override { enableGui = false; };
 
   openbaoPlugins = callPackage ../by-name/op/openbao/plugins.nix { };
