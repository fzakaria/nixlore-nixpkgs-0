From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ics: disable test_gehol
Date: Mon, 11 May 2026 14:36:42 +0000
Message-ID: <519046.patch.c61df78b0788@nixpkgs.nixlore.dev>
In-Reply-To: <519046@nixpkgs.nixlore.dev>
References: <519046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519046/commits/c61df78b0788d6a45e2126403cc4cbf1c3425214
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ics/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/ics/default.nix b/pkgs/development/python-modules/ics/default.nix
index beb0b7b40b35..4822b92fb575 100644
--- a/pkgs/development/python-modules/ics/default.nix
+++ b/pkgs/development/python-modules/ics/default.nix
@@ -47,6 +47,8 @@ buildPythonPackage rec {
     "test_many_lines"
     # AssertionError: 'Europe/Berlin' not found in "tzfile('Atlantic/Jan_Mayen')"
     "test_timezone_not_dropped"
+    # tatsu PEG parser hits recursion limit on the bundled gehol/BA1.ics fixture
+    "test_gehol"
   ];
 
   pythonImportsCheck = [ "ics" ];
