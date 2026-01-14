From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.soundfile: prefer meta.broken over disabled by platform
Date: Wed, 14 Jan 2026 11:34:20 +0000
Message-ID: <480015.patch.2a8439695d1f@nixpkgs.nixlore.dev>
In-Reply-To: <480015@nixpkgs.nixlore.dev>
References: <480015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480015/commits/2a8439695d1f4b9e850c8bbf0597760fb191be68
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/soundfile/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/soundfile/default.nix b/pkgs/development/python-modules/soundfile/default.nix
index aec21950eed7..a2c86469efd9 100644
--- a/pkgs/development/python-modules/soundfile/default.nix
+++ b/pkgs/development/python-modules/soundfile/default.nix
@@ -15,8 +15,7 @@ buildPythonPackage rec {
   pname = "soundfile";
   version = "0.13.1";
   pyproject = true;
-  # https://github.com/bastibe/python-soundfile/issues/157
-  disabled = isPyPy || stdenv.hostPlatform.isi686;
+  disabled = isPyPy;
 
   src = fetchPypi {
     inherit pname version;
@@ -45,5 +44,7 @@ buildPythonPackage rec {
     description = "Audio library based on libsndfile, CFFI and NumPy";
     license = lib.licenses.bsd3;
     homepage = "https://github.com/bastibe/python-soundfile";
+    # https://github.com/bastibe/python-soundfile/issues/157
+    broken = stdenv.hostPlatform.isi686;
   };
 }
