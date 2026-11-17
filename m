From: "ZeikoFr" <54892453+ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.twisted: 26.4.0 -> 26.10.0
Date: Tue, 17 Nov 2026 17:02:18 +0000
Message-ID: <589582.patch.784add1078b8@nixpkgs.nixlore.dev>
In-Reply-To: <589582@nixpkgs.nixlore.dev>
References: <589582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589582/commits/784add1078b8f20f665f4070f1ae09c993d8034b
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/twisted/twisted/blob/twisted-26.10.0/NEWS.rst

Fixes CVE-2026-83813, CVE-2023-44487, CVE-2026-115778, CVE-2026-115775,
CVE-2026-115877, CVE-2026-115774 and CVE-2026-115776.

The pyOpenSSL patch is part of this release. The OpenSSH client tests
are skipped explicitly: ConchServerSetupMixin.skip = None now overrides
the "no ssh client" skip through the MRO.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../python-modules/twisted/default.nix        | 24 +++++++------------
 1 file changed, 8 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/twisted/default.nix b/pkgs/development/python-modules/twisted/default.nix
index e298aabb4d01..b31f2820a359 100644
--- a/pkgs/development/python-modules/twisted/default.nix
+++ b/pkgs/development/python-modules/twisted/default.nix
@@ -5,7 +5,6 @@
   pythonAtLeast,
   pythonOlder,
   fetchFromGitHub,
-  fetchpatch,
   python,
 
   # build-system
@@ -56,29 +55,16 @@
 
 buildPythonPackage rec {
   pname = "twisted";
-  version = "26.4.0";
+  version = "26.10.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "twisted";
     repo = "twisted";
     tag = "twisted-${version}";
-    hash = "sha256-D6vDa+8qwjryKnElPBZgXCNokMX2l3i2bMdtk4FhEp4=";
+    hash = "sha256-o+wTcaUDByZFs63fu4/h5HLt1LFXGjBgh1yK+B/9VPM=";
   };
 
-  patches = [
-    # pyOpenSSL 26.3.0 dropped some deprecated APIs, which breaks various
-    # functionality in twisted. We include the patch which replaces these
-    # with equivalent functionality from pyca/cryptography.
-    # https://github.com/twisted/twisted/issues/12660
-    # https://github.com/twisted/twisted/pull/12661
-    (fetchpatch {
-      name = "twisted-replace-pyopenssl-x509req-with-cryptography-csr.patch";
-      url = "https://github.com/twisted/twisted/commit/5b4601c9965ffc92d6aa952b8c05127d5ac37307.patch";
-      hash = "sha256-mbSZOvzinfUolfOHJl+vEdAEGjy8OF2S/SrTsAbvjIw=";
-    })
-  ];
-
   __darwinAllowLocalNetworking = true;
 
   build-system = [
@@ -114,6 +100,12 @@ buildPythonPackage rec {
           "FileObserverTests.test_getTimezoneOffsetWestOfUTC"
           "FileObserverTests.test_getTimezoneOffsetWithoutDaylightSavingTime"
         ];
+        "src/twisted/conch/test/test_conch.py" = [
+          # ConchServerSetupMixin.skip = None overrides the "no ssh client"
+          # skip of OpenSSHClientMixin through the MRO
+          "OpenSSHClientForwardingTests"
+          "OpenSSHClientRekeyTests"
+        ];
         "src/twisted/test/test_udp.py" = [
           # "No such device" (No multicast support in the build sandbox)
           "MulticastTests.test_joinLeave"
