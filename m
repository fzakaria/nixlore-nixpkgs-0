From: "cyclopentane" <cyclopentane@aidoskyneen.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] soapyairspy: backport cmake < 3.5 fix
Date: Thu, 09 Oct 2025 14:15:36 +0000
Message-ID: <450305.patch.3c4638c3fce5@nixpkgs.nixlore.dev>
In-Reply-To: <450305@nixpkgs.nixlore.dev>
References: <450305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450305/commits/3c4638c3fce58149e5b6265435293c769fce0ba5
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/soapyairspy/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/so/soapyairspy/package.nix b/pkgs/by-name/so/soapyairspy/package.nix
index d6094e550b49..51ac737875f6 100644
--- a/pkgs/by-name/so/soapyairspy/package.nix
+++ b/pkgs/by-name/so/soapyairspy/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   airspy,
   soapysdr,
@@ -24,6 +25,18 @@ stdenv.mkDerivation rec {
     soapysdr
   ];
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/pothosware/SoapyAirspy/commit/1be30c33b394fc4d2aeea4287e8df8701adad5a0.patch";
+      hash = "sha256-ZEIyyd2tOK1diPh8BsEqALHGgdVCV6tZP9xeQNeeXl8=";
+    })
+    # CMake < 3.5 compat fix. Remove after (https://github.com/pothosware/SoapyAirspy/pull/31 is merged && next version bump).
+    (fetchpatch {
+      url = "https://github.com/pothosware/SoapyAirspy/pull/31/commits/0ee4a5e8edff9f2bbea60dd069d2cc958e314a3e.patch";
+      hash = "sha256-TQs4rDw+kRmxnuUwhhq9ioCsbKKniwuspSk/c7wazMM=";
+    })
+  ];
+
   cmakeFlags = [ "-DSoapySDR_DIR=${soapysdr}/share/cmake/SoapySDR/" ];
 
   meta = with lib; {
