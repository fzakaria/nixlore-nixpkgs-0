From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lxst: fix path to `libpulse.so`
Date: Sat, 13 Jun 2026 15:28:55 +0000
Message-ID: <531397.patch.41368cbc61bd@nixpkgs.nixlore.dev>
In-Reply-To: <531397@nixpkgs.nixlore.dev>
References: <531397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531397/commits/41368cbc61bd84e648ace2df025a71b4d757e3d1
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lxst/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/lxst/default.nix b/pkgs/development/python-modules/lxst/default.nix
index d50f6127098e..50d413bc13b7 100644
--- a/pkgs/development/python-modules/lxst/default.nix
+++ b/pkgs/development/python-modules/lxst/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
+  libpulseaudio,
   audioop-lts,
   lxmf,
   numpy,
@@ -24,6 +25,11 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-MAJ1n6EUZ6FmIfKKuM2ppbTVrWkxpjC5KIICo5stc+k=";
   };
 
+  postPatch = ''
+    substituteInPlace LXST/Platforms/linux/soundcard.py \
+      --replace-fail "libpulse.so" "${lib.getLib libpulseaudio}/lib/libpulse.so"
+  '';
+
   build-system = [
     setuptools
   ];
