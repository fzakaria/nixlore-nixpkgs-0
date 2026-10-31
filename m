From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/32] soapysdr: 0.8.1-unstable-2026-01-02 -> 0.9.0
Date: Sat, 31 Oct 2026 12:31:19 +0000
Message-ID: <581390.patch.33d2c7dd15d7@nixpkgs.nixlore.dev>
In-Reply-To: <581390@nixpkgs.nixlore.dev>
References: <581390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581390/commits/33d2c7dd15d759285f7f277938c76653863888fc
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/soapysdr/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/so/soapysdr/package.nix b/pkgs/by-name/so/soapysdr/package.nix
index df4fdebef924..a50195dc5074 100644
--- a/pkgs/by-name/so/soapysdr/package.nix
+++ b/pkgs/by-name/so/soapysdr/package.nix
@@ -18,13 +18,13 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "soapysdr";
   # Don't forget to change passthru.abiVersion
-  version = "0.8.1-unstable-2026-01-02";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "pothosware";
     repo = "SoapySDR";
-    rev = "1551ea0d39ce546b32a15808b9b1241018a89fc8";
-    hash = "sha256-k1ocvnkgmucewWeUgj7hY8hj9gOBl3G2iH9KM2h/Sck=";
+    tag = "soapy-sdr-${finalAttrs.version}";
+    hash = "sha256-Xulk079m/PEe8LvBU/LWhuSrdCEbckpSPw0GoLKTGhs=";
   };
 
   strictDeps = true;
@@ -67,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
     # SOAPY_SDR_ABI_VERSION defined in include/SoapySDR/Version.h
-    abiVersion = "0.8-3";
+    abiVersion = "0.9";
     searchPath = "lib/SoapySDR/modules${finalAttrs.passthru.abiVersion}";
   };
 
