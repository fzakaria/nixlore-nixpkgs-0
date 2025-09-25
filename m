From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.pytest-pudb: mark broken
Date: Thu, 25 Sep 2025 13:38:06 +0000
Message-ID: <446039.patch.b782180e9d04@nixpkgs.nixlore.dev>
In-Reply-To: <446039@nixpkgs.nixlore.dev>
References: <446039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446039/commits/b782180e9d04c250b4b019663602a589ff4f8810
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytest-pudb/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-pudb/default.nix b/pkgs/development/python-modules/pytest-pudb/default.nix
index 5ccaf27b3abc..cdf3ca59194c 100644
--- a/pkgs/development/python-modules/pytest-pudb/default.nix
+++ b/pkgs/development/python-modules/pytest-pudb/default.nix
@@ -28,10 +28,12 @@ buildPythonPackage {
 
   pythonImportsCheck = [ "pytest_pudb" ];
 
-  meta = with lib; {
+  meta = {
+    # https://github.com/wronglink/pytest-pudb/issues/28
+    broken = lib.versionAtLeast pytest.version "8.4.0";
     description = "Pytest PuDB debugger integration";
     homepage = "https://github.com/wronglink/pytest-pudb";
-    license = licenses.mit;
-    maintainers = with maintainers; [ thornycrackers ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ thornycrackers ];
   };
 }
