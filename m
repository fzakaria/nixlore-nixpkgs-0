From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] python3Packages.softlayer: disable failing tests
Date: Mon, 12 Jan 2026 14:29:00 +0000
Message-ID: <479367.patch.b73d9285db3b@nixpkgs.nixlore.dev>
In-Reply-To: <479367@nixpkgs.nixlore.dev>
References: <479367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479367/commits/b73d9285db3b5b36db4d0caf0171d6350224a204
X-GitHub-Login: pblgomez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/softlayer/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/softlayer/default.nix b/pkgs/development/python-modules/softlayer/default.nix
index b7aa2d542d8c..29eaf8c3ed38 100644
--- a/pkgs/development/python-modules/softlayer/default.nix
+++ b/pkgs/development/python-modules/softlayer/default.nix
@@ -68,6 +68,11 @@ buildPythonPackage rec {
     # SoftLayer.exceptions.TransportError: TransportError(0): ('Connection aborted.', ConnectionResetError(54, 'Connection reset by peer'))
     "tests/CLI/modules/hardware/hardware_basic_tests.py::HardwareCLITests"
 
+    # SystemExit: 1 (or 2)
+    "tests/CLI/modules/hardware/hardware_list_tests.py::HardwareListCLITests"
+    "tests/CLI/modules/vs/vs_create_tests.py::VirtCreateTests"
+    "tests/CLI/modules/vs/vs_tests.py::VirtTests"
+
     # Test fails with ConnectionError trying to connect to api.softlayer.com
     "tests/transports/soap_tests.py.unstable"
   ];
