From: "scarlet-storm" <12461256+scarlet-storm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nvme-cli: enable man pages
Date: Thu, 24 Sep 2026 06:43:40 +0000
Message-ID: <566405.patch.bb3f70315a2e@nixpkgs.nixlore.dev>
In-Reply-To: <566405@nixpkgs.nixlore.dev>
References: <566405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566405/commits/bb3f70315a2ec8d7ca47e09ee9786fe53debd331
X-GitHub-Login: scarlet-storm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

man pages are disabled by default and require meson option to enable.
---
 pkgs/by-name/nv/nvme-cli/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/nv/nvme-cli/package.nix b/pkgs/by-name/nv/nvme-cli/package.nix
index f4660672415e..579a5ebd6591 100644
--- a/pkgs/by-name/nv/nvme-cli/package.nix
+++ b/pkgs/by-name/nv/nvme-cli/package.nix
@@ -23,8 +23,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-gW95iJF9RnPC1mcoLjS3r+4tZhX+TP4BSOMU0uB256A=";
   };
 
+  outputs = [
+    "out"
+    "man"
+  ];
+
   mesonFlags = [
     "-Dversion-tag=${finalAttrs.version}"
+    "-Ddocs=man"
   ];
 
   nativeBuildInputs = [
