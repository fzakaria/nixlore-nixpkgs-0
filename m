From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] iptables: modernize derivation
Date: Tue, 21 Apr 2026 16:03:59 +0000
Message-ID: <512129.patch.b2aa326b7355@nixpkgs.nixlore.dev>
In-Reply-To: <512129@nixpkgs.nixlore.dev>
References: <512129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512129/commits/b2aa326b7355b847704783603083438c2996299b
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ip/iptables/package.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ip/iptables/package.nix b/pkgs/by-name/ip/iptables/package.nix
index 701f906db213..edac9389c652 100644
--- a/pkgs/by-name/ip/iptables/package.nix
+++ b/pkgs/by-name/ip/iptables/package.nix
@@ -29,19 +29,15 @@
   iputils,
 }:
 
-let
-  version = "1.8.13";
-  pname = "iptables";
-in
-
 stdenv.mkDerivation (finalAttrs: {
-  inherit pname version;
+  pname = "iptables";
+  version = "1.8.13";
 
   __structuredAttrs = true;
 
   src = fetchurl {
-    url = "https://www.netfilter.org/projects/${pname}/files/${pname}-${version}.tar.xz";
-    sha256 = "GvzTPano+ROs5qISZ4gWLiB+JvXV4pxlc8Dlgf/Fi5k=";
+    url = "https://www.netfilter.org/projects/iptables/files/iptables-${finalAttrs.version}.tar.xz";
+    hash = "sha256-GvzTPano+ROs5qISZ4gWLiB+JvXV4pxlc8Dlgf/Fi5k=";
   };
 
   outputs = [
