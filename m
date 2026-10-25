From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Revert "python3Packages.time-machine: skip some tests on 32-bit time_t"
Date: Sun, 25 Oct 2026 06:38:01 +0000
Message-ID: <578642.patch.e5e0728c3d70@nixpkgs.nixlore.dev>
In-Reply-To: <578642@nixpkgs.nixlore.dev>
References: <578642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578642/commits/e5e0728c3d70b76fef5afd38d92a27da218f912e
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit d46737b3de0e8d7958688e75a69c6b07bdf4adc1.
---
 pkgs/development/python-modules/time-machine/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/python-modules/time-machine/default.nix b/pkgs/development/python-modules/time-machine/default.nix
index 88eb06d6cd87..040553d51837 100644
--- a/pkgs/development/python-modules/time-machine/default.nix
+++ b/pkgs/development/python-modules/time-machine/default.nix
@@ -57,11 +57,6 @@ buildPythonPackage (finalAttrs: {
     "test_destination_datetime_tzinfo_zoneinfo"
     "test_move_to_datetime_with_tzinfo_zoneinfo"
     "test_localtime_and_gmtime_match_datetime"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.is32bit [
-    # FIXME(time32)
-    "distant_destination"
-    "test_fuzz"
   ];
 
   pythonImportsCheck = [ "time_machine" ];
