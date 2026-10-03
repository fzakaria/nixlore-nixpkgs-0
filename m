From: "Shivashis Padhi" <shivashispadhi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pydicom: Add stripExclude for data files in pydicom
Date: Sat, 03 Oct 2026 13:19:49 +0000
Message-ID: <569797.patch.3d8c093c74b9@nixpkgs.nixlore.dev>
In-Reply-To: <569797@nixpkgs.nixlore.dev>
References: <569797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569797/commits/3d8c093c74b9083793f6fc561f6c025ef1c89845
X-GitHub-Login: plant99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydicom/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pydicom/default.nix b/pkgs/development/python-modules/pydicom/default.nix
index 5634acf70a50..f7e25b17c2f3 100644
--- a/pkgs/development/python-modules/pydicom/default.nix
+++ b/pkgs/development/python-modules/pydicom/default.nix
@@ -63,7 +63,10 @@ buildPythonPackage (finalAttrs: {
     writableTmpDirAsHomeHook
   ]
   ++ finalAttrs.passthru.optional-dependencies.pixeldata;
-
+  # this package ships dicom data files which, when 'strip' (llvm-strip on darwin)
+  # runs and perceived to be empty COFF objects due to leading zero bytes,
+  # are truncated to 24 bytes, corrupting the data files
+  stripExclude = [ "*/pydicom/data/*" ];
   passthru.pydicom-data = test_data;
 
   doCheck = false; # circular dependency
