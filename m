From: "Petr Portnov" <mrjarviscraft+nix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openvpn3: add `passthru.updateScript`
Date: Mon, 21 Jul 2025 23:49:01 +0000
Message-ID: <427271.patch.eed9239332f3@nixpkgs.nixlore.dev>
In-Reply-To: <427271@nixpkgs.nixlore.dev>
References: <427271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427271/commits/eed9239332f35b299f99729dd287f377f1f17b42
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 83f86863280f5af909c7886f0af334ec0e050927)
---
 pkgs/by-name/op/openvpn3/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openvpn3/package.nix b/pkgs/by-name/op/openvpn3/package.nix
index cf25ba7abce8..e6055468bc69 100644
--- a/pkgs/by-name/op/openvpn3/package.nix
+++ b/pkgs/by-name/op/openvpn3/package.nix
@@ -22,12 +22,12 @@
   gdbuspp,
   cmake,
   git,
+  nix-update-script,
   enableSystemdResolved ? true,
 }:
 
 stdenv.mkDerivation rec {
   pname = "openvpn3";
-  # also update openvpn3-core
   version = "24.1";
 
   src = fetchFromGitHub {
@@ -114,6 +114,8 @@ stdenv.mkDerivation rec {
 
   NIX_LDFLAGS = "-lpthread";
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "OpenVPN 3 Linux client";
     license = lib.licenses.agpl3Plus;
