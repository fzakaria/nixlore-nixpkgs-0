From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qpdf: get more useful test output
Date: Tue, 19 Aug 2025 16:39:13 +0000
Message-ID: <435039.patch.4d5c55407401@nixpkgs.nixlore.dev>
In-Reply-To: <435039@nixpkgs.nixlore.dev>
References: <435039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435039/commits/4d5c5540740120810ae4b10eee1eb314b530be21
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qp/qpdf/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/qp/qpdf/package.nix b/pkgs/by-name/qp/qpdf/package.nix
index 857ea50290a1..5531aff39c17 100644
--- a/pkgs/by-name/qp/qpdf/package.nix
+++ b/pkgs/by-name/qp/qpdf/package.nix
@@ -6,6 +6,7 @@
   libjpeg,
   perl,
   zlib,
+  ctestCheckHook,
 
   # for passthru.tests
   cups-filters,
@@ -45,9 +46,15 @@ stdenv.mkDerivation (finalAttrs: {
     libjpeg
   ];
 
+  nativeCheckInputs = [ ctestCheckHook ];
+
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
+  cmakeFlags = [
+    (lib.cmakeBool "SHOW_FAILED_TEST_OUTPUT" true)
+  ];
+
   preConfigure = ''
     patchShebangs qtest/bin/qtest-driver
     patchShebangs run-qtest
