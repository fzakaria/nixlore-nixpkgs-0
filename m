From: "ennnvy" <nv@m-labs.ph>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.qasync: disable failing tests with pytest9
Date: Thu, 20 Aug 2026 04:19:57 +0000
Message-ID: <554586.patch.f7fb6a213cef@nixpkgs.nixlore.dev>
In-Reply-To: <554586@nixpkgs.nixlore.dev>
References: <554586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554586/commits/f7fb6a213cefe93e38820554053a940f445a313f
X-GitHub-Login: ennnnnvy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/qasync/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/qasync/default.nix b/pkgs/development/python-modules/qasync/default.nix
index db54bb345ed2..ff991738d113 100644
--- a/pkgs/development/python-modules/qasync/default.nix
+++ b/pkgs/development/python-modules/qasync/default.nix
@@ -40,6 +40,13 @@ buildPythonPackage rec {
     "tests/test_run.py"
   ];
 
+  # qasync fails these tests due to a compatibility issue with Pytest 9:
+  # https://github.com/CabbageDevelopment/qasync/issues/178
+  disabledTests = [
+    "test_no_stale_reference_as_argument"
+    "test_no_stale_reference_as_result"
+  ];
+
   meta = {
     description = "Allows coroutines to be used in PyQt/PySide applications by providing an implementation of the PEP 3156 event-loop";
     homepage = "https://github.com/CabbageDevelopment/qasync";
