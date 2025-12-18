From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/29] vmTools: introduce CentOS Stream 9
Date: Thu, 18 Dec 2025 06:22:56 +0000
Message-ID: <471901.patch.627a540b239b@nixpkgs.nixlore.dev>
In-Reply-To: <471901@nixpkgs.nixlore.dev>
References: <471901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471901/commits/627a540b239bbefa0fefdea2f5c7875238c012bd
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/vm/default.nix | 50 +++++++++++++++++++++++++++++++
 pkgs/build-support/vm/test.nix    |  1 +
 2 files changed, 51 insertions(+)

diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
index 68e83e2962c3..333848f1bdca 100644
--- a/pkgs/build-support/vm/default.nix
+++ b/pkgs/build-support/vm/default.nix
@@ -1050,6 +1050,31 @@ let
       packages = commonFedoraPackages ++ [ "gpgverify" ];
       unifiedSystemDir = true;
     };
+
+    centosStream9x86_64 = {
+      name = "centos-stream-9-x86_64";
+      fullName = "CentOS Stream 9 (x86_64)";
+      packagesLists = [
+        (fetchurl {
+          url = "https://mirror.stream.centos.org/9-stream/BaseOS/x86_64/os/repodata/737e7bb91d5464e0cc258ff5ae5070a00d682c39fc2de0b9b55df671022ba732-primary.xml.gz";
+          hash = "sha256-c357uR1UZODMJY/1rlBwoA1oLDn8LeC5tV32cQIrpzI=";
+        })
+        (fetchurl {
+          url = "https://mirror.stream.centos.org/9-stream/AppStream/x86_64/os/repodata/9f0c1578e5df33e6479a1d3e5397b87ecaa1b5bac7fd34de6c837bddb3949fde-primary.xml.gz";
+          hash = "sha256-nwwVeOXfM+ZHmh0+U5e4fsqhtbrH/TTebIN73bOUn94=";
+        })
+      ];
+      urlPrefixes = [
+        "https://mirror.stream.centos.org/9-stream/BaseOS/x86_64/os"
+        "https://mirror.stream.centos.org/9-stream/AppStream/x86_64/os"
+      ];
+      archs = [
+        "noarch"
+        "x86_64"
+      ];
+      packages = commonCentOSStreamPackages;
+      unifiedSystemDir = true;
+    };
   };
 
   # The set of supported Dpkg-based distributions.
@@ -1304,6 +1329,31 @@ let
     "unzip"
   ];
 
+  commonCentOSStreamPackages = [
+    "annobin"
+    "autoconf"
+    "automake"
+    "basesystem"
+    "bzip2"
+    "curl"
+    "diffutils"
+    "centos-stream-release"
+    "findutils"
+    "gawk"
+    "gcc-c++"
+    "gcc-plugin-annobin"
+    "glibc-gconv-extra"
+    "gzip"
+    "make"
+    "patch"
+    "perl"
+    "pkgconf"
+    "rpm"
+    "rpm-build"
+    "tar"
+    "unzip"
+  ];
+
   commonRHELPackages = [
     "autoconf"
     "automake"
diff --git a/pkgs/build-support/vm/test.nix b/pkgs/build-support/vm/test.nix
index 65bb49b18ef8..6c4d7cb8b0dd 100644
--- a/pkgs/build-support/vm/test.nix
+++ b/pkgs/build-support/vm/test.nix
@@ -48,5 +48,6 @@ in
 
   testFedora42Image = makeImageTestScript diskImages.fedora42x86_64;
   testFedora43Image = makeImageTestScript diskImages.fedora43x86_64;
+  testCentOSStream9Image = makeImageTestScript diskImages.centosStream9x86_64;
   testUbuntuImage = makeImageTestScript diskImages.ubuntu2404x86_64;
 }
