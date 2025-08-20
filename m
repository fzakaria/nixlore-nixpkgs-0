From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.python-etcd: unpin etcd_3_4 and mark broken
Date: Wed, 20 Aug 2025 18:31:17 +0000
Message-ID: <435349.patch.41f86c330fa5@nixpkgs.nixlore.dev>
In-Reply-To: <435349@nixpkgs.nixlore.dev>
References: <435349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435349/commits/41f86c330fa57db5282e0ee1b70be51c80b81c13
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-etcd/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-etcd/default.nix b/pkgs/development/python-modules/python-etcd/default.nix
index def0b49aecaa..5931aa1d4a9c 100644
--- a/pkgs/development/python-modules/python-etcd/default.nix
+++ b/pkgs/development/python-modules/python-etcd/default.nix
@@ -7,7 +7,7 @@
   urllib3,
   dnspython,
   pytestCheckHook,
-  etcd_3_4,
+  etcd,
   mock,
   pyopenssl,
 }:
@@ -33,7 +33,7 @@ buildPythonPackage {
 
   nativeCheckInputs = [
     pytestCheckHook
-    etcd_3_4
+    etcd
     mock
     pyopenssl
   ];
@@ -63,5 +63,6 @@ buildPythonPackage {
     description = "Python client for Etcd";
     homepage = "https://github.com/jplana/python-etcd";
     license = lib.licenses.mit;
+    broken = true; # At 2025-09-17
   };
 }
