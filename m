From: "cyclopentane" <cyclopentane@aidoskyneen.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] soapyremote: backport cmake < 3.5.0 fix
Date: Thu, 09 Oct 2025 14:22:03 +0000
Message-ID: <450314.patch.e884274feb1c@nixpkgs.nixlore.dev>
In-Reply-To: <450314@nixpkgs.nixlore.dev>
References: <450314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450314/commits/e884274feb1c81803c69eee429678e7977130d88
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/soapyremote/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/so/soapyremote/package.nix b/pkgs/by-name/so/soapyremote/package.nix
index b500b85c2da2..3c592da07d6a 100644
--- a/pkgs/by-name/so/soapyremote/package.nix
+++ b/pkgs/by-name/so/soapyremote/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   soapysdr,
   avahi,
@@ -28,6 +29,13 @@ stdenv.mkDerivation {
     avahi
   ];
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/pothosware/SoapyRemote/commit/40c3ef9053b63885b7444ce7e9ef00d2c7964c9d.patch";
+      hash = "sha256-kEx4gge+AQW/LSUyo+aWXlqDzXjoxCfn3pi2mk5xsNI=";
+    })
+  ];
+
   cmakeFlags = [ "-DSoapySDR_DIR=${soapysdr}/share/cmake/SoapySDR/" ];
 
   env.NIX_CFLAGS_COMPILE = toString (
