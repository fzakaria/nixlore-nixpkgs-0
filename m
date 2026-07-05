From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xdp-tools: strip debug info from test binaries
Date: Sun, 05 Jul 2026 06:28:07 +0000
Message-ID: <538590.patch.905b0253a61d@nixpkgs.nixlore.dev>
In-Reply-To: <538590@nixpkgs.nixlore.dev>
References: <538590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538590/commits/905b0253a61db1719f8ad34020ec704e33ad17a8
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
