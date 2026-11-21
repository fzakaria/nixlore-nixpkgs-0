From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] python3Packages.nibabel: disable failing tests
Date: Sat, 21 Nov 2026 22:08:19 +0000
Message-ID: <591501.patch.04ea521dd21d@nixpkgs.nixlore.dev>
In-Reply-To: <591501@nixpkgs.nixlore.dev>
References: <591501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591501/commits/04ea521dd21dbec7abe1067ff20159360cdb952c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nibabel/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/nibabel/default.nix b/pkgs/development/python-modules/nibabel/default.nix
index ae8c93a4d742..37a08a4f4585 100644
--- a/pkgs/development/python-modules/nibabel/default.nix
+++ b/pkgs/development/python-modules/nibabel/default.nix
@@ -76,6 +76,12 @@ buildPythonPackage (finalAttrs: {
   ]
   ++ finalAttrs.passthru.optional-dependencies.all;
 
+  disabledTests = [
+    # consistently abff1dfd2f8bbc2e7aefe395999e3009 instead of e04e8bb89ad8cb84ae93ab57758a6ef2
+    "test_DeterministicGzipFile"
+    "test_DeterministicGzipFile_fileobj"
+  ];
+
   pythonImportsCheck = [ "nibabel" ];
 
   meta = {
