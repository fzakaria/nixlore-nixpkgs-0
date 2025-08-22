From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qpdf: disable timestamp test for now
Date: Fri, 22 Aug 2025 13:41:30 +0000
Message-ID: <435883.patch.3d9a85af6459@nixpkgs.nixlore.dev>
In-Reply-To: <435883@nixpkgs.nixlore.dev>
References: <435883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435883/commits/3d9a85af645916f15be3c773a0b4903335205cb4
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../qp/qpdf/disable-timestamp-test.patch      | 31 +++++++++++++++++++
 pkgs/by-name/qp/qpdf/package.nix              | 10 ++++++
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/qp/qpdf/disable-timestamp-test.patch

diff --git a/pkgs/by-name/qp/qpdf/disable-timestamp-test.patch b/pkgs/by-name/qp/qpdf/disable-timestamp-test.patch
new file mode 100644
index 000000000000..97509f27a318
--- /dev/null
+++ b/pkgs/by-name/qp/qpdf/disable-timestamp-test.patch
@@ -0,0 +1,31 @@
+diff --git a/libtests/qtest/qutil/qutil.out b/libtests/qtest/qutil/qutil.out
+index a5f7b108c7..08c6c2eccc 100644
+--- a/libtests/qtest/qutil/qutil.out
++++ b/libtests/qtest/qutil/qutil.out
+@@ -126,13 +126,6 @@
+ create file
+ rename over existing
+ delete file
+----- timestamp
+-D:20210209144925-05'00'
+-2021-02-09T14:49:25-05:00
+-D:20210210011925+05'30'
+-2021-02-10T01:19:25+05:30
+-D:20210209191925Z
+-2021-02-09T19:19:25Z
+ ---- is_long_long
+ done
+ ---- memory usage
+diff --git a/libtests/qutil.cc b/libtests/qutil.cc
+index 78ae82c8e3..daa9281a19 100644
+--- a/libtests/qutil.cc
++++ b/libtests/qutil.cc
+@@ -766,8 +766,6 @@
+         hex_encode_decode_test();
+         std::cout << "---- rename/delete" << std::endl;
+         rename_delete_test();
+-        std::cout << "---- timestamp" << std::endl;
+-        timestamp_test();
+         std::cout << "---- is_long_long" << std::endl;
+         is_long_long_test();
+         std::cout << "---- memory usage" << std::endl;
diff --git a/pkgs/by-name/qp/qpdf/package.nix b/pkgs/by-name/qp/qpdf/package.nix
index 5531aff39c17..f865daf1c4f4 100644
--- a/pkgs/by-name/qp/qpdf/package.nix
+++ b/pkgs/by-name/qp/qpdf/package.nix
@@ -64,6 +64,16 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
+  # Cursed system‐dependent(?!) failure with libc++ because another
+  # test in the same process sets the global locale; skip for now.
+  #
+  # See:
+  # * <https://github.com/llvm/llvm-project/issues/39399>
+  # * <https://github.com/llvm/llvm-project/issues/123309>
+  ${if stdenv.cc.libcxx != null then "patches" else null} = [
+    ./disable-timestamp-test.patch
+  ];
+
   passthru.tests = {
     pkg-config = testers.hasPkgConfigModules { package = finalAttrs.finalPackage; };
     inherit (python3.pkgs) pikepdf;
