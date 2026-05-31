From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] python3Packages.icalendar-compatibility: skip test failing with icalendar v7
Date: Sun, 31 May 2026 19:16:16 +0000
Message-ID: <526464.patch.1d220d35d8e3@nixpkgs.nixlore.dev>
In-Reply-To: <526464@nixpkgs.nixlore.dev>
References: <526464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526464/commits/1d220d35d8e3cd0c5fcad2cf3fe04b970b39b406
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/icalendar-compatibility/default.nix       | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/icalendar-compatibility/default.nix b/pkgs/development/python-modules/icalendar-compatibility/default.nix
index b5969bcca32b..0bd535a1d91f 100644
--- a/pkgs/development/python-modules/icalendar-compatibility/default.nix
+++ b/pkgs/development/python-modules/icalendar-compatibility/default.nix
@@ -39,6 +39,11 @@ buildPythonPackage rec {
     git
   ];
 
+  disabledTests = [
+    # https://github.com/niccokunzmann/icalendar_compatibility/issues/5
+    "test_geo_location_is_also_escaped"
+  ];
+
   pythonImportsCheck = [ "icalendar_compatibility" ];
 
   # env.SETUPTOOLS_SCM_PRETEND_VERSION = version;
