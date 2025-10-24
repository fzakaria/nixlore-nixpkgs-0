From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.backports-zstd: fix hash
Date: Fri, 24 Oct 2025 11:49:49 +0000
Message-ID: <455215.patch.57d1e5e1c955@nixpkgs.nixlore.dev>
In-Reply-To: <455215@nixpkgs.nixlore.dev>
References: <455215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455215/commits/57d1e5e1c9554873af6d02fd3478c9cef4442008
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The old hash was invalid because of a problem with line ending
normalization in the zstd module:

    $ file /nix/store/3v178rjmmyxlb5s9bn0nvq5xzcixlali-source/src/c/zstd/build/VS2008/fullbench/fullbench.vcproj /nix/store/qagxczby82d2pvwsv9nancayx2ywfr51-source/src/c/zstd/build/VS2008/fullbench/fullbench.vcproj
    /nix/store/3v178rjmmyxlb5s9bn0nvq5xzcixlali-source/src/c/zstd/build/VS2008/fullbench/fullbench.vcproj: XML 1.0 document, ASCII text
    /nix/store/qagxczby82d2pvwsv9nancayx2ywfr51-source/src/c/zstd/build/VS2008/fullbench/fullbench.vcproj: XML 1.0 document, ASCII text, with CRLF line terminators

We don't need that module so let's remove it from `src`.
---
 .../development/python-modules/backports-zstd/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/backports-zstd/default.nix b/pkgs/development/python-modules/backports-zstd/default.nix
index 6050f2c4975b..412b35bcb992 100644
--- a/pkgs/development/python-modules/backports-zstd/default.nix
+++ b/pkgs/development/python-modules/backports-zstd/default.nix
@@ -17,10 +17,16 @@ buildPythonPackage rec {
     repo = "backports.zstd";
     tag = "v${version}";
     fetchSubmodules = true;
-    hash = "sha256-MRtj40vjCPtV9/RDgun/APzva4lv+TnXeBKD9RNlkII=";
+    postFetch = ''
+      rm -r "$out/src/c/zstd"
+    '';
+    hash = "sha256-5t5ET8b65v4ArV9zrmu+kDXLG3QQRpMMZPSG+RRaCLk=";
   };
 
   postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail 'ROOT_PATH / "src" / "c" / "zstd"' 'Path("${zstd.src}")'
+
     # need to preserve $PYTHONPATH when calling sys.executable
     substituteInPlace tests/test/support/script_helper.py \
       --replace-fail "return __cached_interp_requires_environment" "return True"
