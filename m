From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] python3Packages.time-machine: skip some tests on 32-bit time_t
Date: Thu, 08 Oct 2026 18:10:08 +0000
Message-ID: <571813.patch.d46737b3de0e@nixpkgs.nixlore.dev>
In-Reply-To: <571813@nixpkgs.nixlore.dev>
References: <571813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571813/commits/d46737b3de0e8d7958688e75a69c6b07bdf4adc1
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/time-machine/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/time-machine/default.nix b/pkgs/development/python-modules/time-machine/default.nix
index 4603e8ba8ad5..37b3a8503c71 100644
--- a/pkgs/development/python-modules/time-machine/default.nix
+++ b/pkgs/development/python-modules/time-machine/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   freezegun,
@@ -44,6 +45,10 @@ buildPythonPackage (finalAttrs: {
     "test_destination_datetime_tzinfo_zoneinfo"
     "test_move_to_datetime_with_tzinfo_zoneinfo"
     "test_localtime_and_gmtime_match_datetime"
+  ] ++ lib.optionals stdenv.hostPlatform.is32bit [
+    # FIXME(time32)
+    "distant_destination"
+    "test_fuzz"
   ];
 
   pythonImportsCheck = [ "time_machine" ];
