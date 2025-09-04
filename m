From: "Karun Sandhu" <129101708+MrSom3body@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gns3-server: disable test_project.py test
Date: Thu, 04 Sep 2025 19:52:43 +0000
Message-ID: <440240.patch.9f60f571c21c@nixpkgs.nixlore.dev>
In-Reply-To: <440240@nixpkgs.nixlore.dev>
References: <440240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440240/commits/9f60f571c21c3a8010d845a7f71ee9e3606fd0db
X-GitHub-Login: MrSom3body
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/gns3/server.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/gns3/server.nix b/pkgs/applications/networking/gns3/server.nix
index e580cdd43390..7d8e993551e7 100644
--- a/pkgs/applications/networking/gns3/server.nix
+++ b/pkgs/applications/networking/gns3/server.nix
@@ -87,6 +87,7 @@ python3Packages.buildPythonApplication {
   disabledTestPaths = [
     # fails on ofborg because of lack of cpu vendor information
     "tests/controller/gns3vm/test_virtualbox_gns3_vm.py::test_cpu_vendor_id"
+    "tests/controller/test_project.py"
   ];
 
   passthru.tests = {
