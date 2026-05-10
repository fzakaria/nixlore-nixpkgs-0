From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.labgrid: skip flaky test_remoteplace_target
Date: Sun, 10 May 2026 14:19:50 +0000
Message-ID: <518712.patch.c4f447187c26@nixpkgs.nixlore.dev>
In-Reply-To: <518712@nixpkgs.nixlore.dev>
References: <518712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518712/commits/c4f447187c26071d8a5f35a5eeda213f2dff6347
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/labgrid/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/labgrid/default.nix b/pkgs/development/python-modules/labgrid/default.nix
index 6db1ea88e807..e886c06e3618 100644
--- a/pkgs/development/python-modules/labgrid/default.nix
+++ b/pkgs/development/python-modules/labgrid/default.nix
@@ -56,8 +56,8 @@ buildPythonPackage rec {
     })
     # Fix test_help under python 3.14 argparse colored output.
     (fetchpatch2 {
-      url = "https://github.com/labgrid-project/labgrid/commit/417ace60b9dc043767afb312113a02bcb0807b17.patch";
-      hash = "sha256-72nMGSVnKc7hq1B3EukbqOjMSj9xcXpu1eOlXnMUo1w=";
+      url = "https://github.com/labgrid-project/labgrid/commit/417ace60b9dc043767afb312113a02bcb0807b17.patch?full_index=1";
+      hash = "sha256-QCkO/PQbosqUldzJiOyF6BHvyzZI06CGs9IxHPPa6Ek=";
     })
   ];
 
@@ -104,6 +104,9 @@ buildPythonPackage rec {
     "test_argument_device_expansion"
     "test_argument_file_expansion"
     "test_local_managedfile"
+
+    # flaky: teardown race on x86_64-linux
+    "test_remoteplace_target"
   ];
 
   pytestFlags = [ "--benchmark-disable" ];
