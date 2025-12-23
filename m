From: "Samuel Silva" <samuel@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.labgrid: disabled flaky tests
Date: Tue, 23 Dec 2025 17:26:08 +0000
Message-ID: <473625.patch.aeae91c8b307@nixpkgs.nixlore.dev>
In-Reply-To: <473625@nixpkgs.nixlore.dev>
References: <473625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473625/commits/aeae91c8b30738ab2d599d7f7193a89b7f112303
X-GitHub-Login: znaniye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed typo `disabledtests`.

Signed-off-by: Samuel Silva <samuel@ossystems.com.br>
---
 pkgs/development/python-modules/labgrid/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/labgrid/default.nix b/pkgs/development/python-modules/labgrid/default.nix
index 52cdf89f4e0d..e4bb6ac0eef2 100644
--- a/pkgs/development/python-modules/labgrid/default.nix
+++ b/pkgs/development/python-modules/labgrid/default.nix
@@ -90,9 +90,14 @@ buildPythonPackage rec {
     pytest-dependency
   ];
 
-  disabledtests = [
+  disabledTests = [
     # flaky, timing sensitive
     "test_timing"
+
+    # flaky, depends on ssh connection
+    "test_argument_device_expansion"
+    "test_argument_file_expansion"
+    "test_local_managedfile"
   ];
 
   pytestFlags = [ "--benchmark-disable" ];
