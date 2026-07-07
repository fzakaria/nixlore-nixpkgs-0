From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xdp-tools: strip debug info from test binaries
Date: Tue, 07 Jul 2026 05:37:38 +0000
Message-ID: <539158.patch.5ab9cfd6104b@nixpkgs.nixlore.dev>
In-Reply-To: <539158@nixpkgs.nixlore.dev>
References: <539158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539158/commits/5ab9cfd6104bd6e6522523cf3af16585b6551a58
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 905b0253a61db1719f8ad34020ec704e33ad17a8)
---
 pkgs/by-name/xd/xdp-tools/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/xd/xdp-tools/package.nix b/pkgs/by-name/xd/xdp-tools/package.nix
index 23e2125719e7..2f5039187884 100644
--- a/pkgs/by-name/xd/xdp-tools/package.nix
+++ b/pkgs/by-name/xd/xdp-tools/package.nix
@@ -92,6 +92,12 @@ stdenv.mkDerivation (finalAttrs: {
     nuke-refs "$lib"/lib/bpf/*.o
   '';
 
+  stripDebugList = [
+    "bin"
+    "lib"
+    "share/xdp-tools"
+  ];
+
   meta = {
     homepage = "https://github.com/xdp-project/xdp-tools";
     description = "Library and utilities for use with XDP";
