From: "edef" <edef@edef.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] patchelf: disable -static for tests which need shared libs
Date: Thu, 30 Apr 2026 20:06:44 +0000
Message-ID: <515157.patch.72cca968ce6a@nixpkgs.nixlore.dev>
In-Reply-To: <515157@nixpkgs.nixlore.dev>
References: <515157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515157/commits/72cca968ce6a4066d06c0e8430ac70661e13567e
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Luna Nova <git@lunnova.dev>
---
 pkgs/development/tools/misc/patchelf/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/tools/misc/patchelf/default.nix b/pkgs/development/tools/misc/patchelf/default.nix
index 086e18e94185..3d2a762d62ba 100644
--- a/pkgs/development/tools/misc/patchelf/default.nix
+++ b/pkgs/development/tools/misc/patchelf/default.nix
@@ -27,6 +27,13 @@ stdenv.mkDerivation rec {
   # fails 8 out of 24 tests, problems when loading libc.so.6
   doCheck = stdenv.name == "stdenv-linux";
 
+  # Drop -static from pkgsStatic for the check phase, patchelf stays static
+  # Test suite uses shared library fixtures
+  # FIXME: rebuild avoidance, swap to optionalString in staging
+  preCheck = lib.optionalDrvAttr stdenv.hostPlatform.isStatic ''
+    export NIX_CFLAGS_LINK="''${NIX_CFLAGS_LINK//-static/}"
+  '';
+
   meta = {
     homepage = "https://github.com/NixOS/patchelf";
     license = lib.licenses.gpl3Plus;
