From: "lukts30" <llukas21307@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] libguestfs-appliance-{fedora,nixos}: enable strictDeps and __structuredAttrs
Date: Thu, 04 Dec 2025 23:50:54 +0000
Message-ID: <467947.patch.858dfc327299@nixpkgs.nixlore.dev>
In-Reply-To: <467947@nixpkgs.nixlore.dev>
References: <467947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467947/commits/858dfc3272997ca93ace54effb2c43e9790c936e
X-GitHub-Login: lukts30
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libguestfs-appliance-fedora/package.nix | 3 +++
 pkgs/by-name/li/libguestfs-appliance-nixos/package.nix  | 3 +++
 2 files changed, 6 insertions(+)

diff --git a/pkgs/by-name/li/libguestfs-appliance-fedora/package.nix b/pkgs/by-name/li/libguestfs-appliance-fedora/package.nix
index 39c80a5be646..86f4a9865f10 100644
--- a/pkgs/by-name/li/libguestfs-appliance-fedora/package.nix
+++ b/pkgs/by-name/li/libguestfs-appliance-fedora/package.nix
@@ -8,6 +8,9 @@ stdenvNoCC.mkDerivation rec {
   pname = "libguestfs-appliance-fedora";
   version = "1.56.0";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchurl {
     url = "https://download.libguestfs.org/binaries/appliance/appliance-${version}.tar.xz";
     hash = "sha256-YbJlNaogMyutdtc7d+etyJvdd//yE8tedsZfkGXJr54=";
diff --git a/pkgs/by-name/li/libguestfs-appliance-nixos/package.nix b/pkgs/by-name/li/libguestfs-appliance-nixos/package.nix
index b641f583c358..0d90888a6d2c 100644
--- a/pkgs/by-name/li/libguestfs-appliance-nixos/package.nix
+++ b/pkgs/by-name/li/libguestfs-appliance-nixos/package.nix
@@ -224,6 +224,9 @@ stdenvNoCC.mkDerivation {
   name = "libguestfs-appliance-nixos";
   version = libguestfs.version;
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   phases = [
     "buildPhase"
     "installPhase"
