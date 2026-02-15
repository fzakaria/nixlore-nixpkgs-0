From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libvpx: patch includedir in pkg-config module
Date: Sun, 15 Feb 2026 18:07:09 +0000
Message-ID: <490770.patch.5df593d64c92@nixpkgs.nixlore.dev>
In-Reply-To: <490770@nixpkgs.nixlore.dev>
References: <490770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490770/commits/5df593d64c92bcf58e2d5415d679d282134e1d44
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should make no difference at the moment because it's done in the
fixup phase by the global hook which I'm intending to remove.

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/li/libvpx/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/li/libvpx/package.nix b/pkgs/by-name/li/libvpx/package.nix
index 68f4dba31644..68c9fddac671 100644
--- a/pkgs/by-name/li/libvpx/package.nix
+++ b/pkgs/by-name/li/libvpx/package.nix
@@ -159,6 +159,9 @@ stdenv.mkDerivation (finalAttrs: {
       --replace "check_add_cflags -Wparentheses-equality" "" \
       --replace "check_add_cflags -Wunreachable-code-loop-increment" "" \
       --replace "check_cflags -Wshorten-64-to-32 && add_cflags_only -Wshorten-64-to-32" ""
+
+    substituteInPlace libs.mk \
+      --replace-fail 'includedir=$''${prefix}' 'includedir=${placeholder "dev"}'
   '';
 
   outputs = [
