From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] libcec: wrap pyCecClient so it can be directly executed
Date: Mon, 12 Oct 2026 18:21:41 +0000
Message-ID: <573303.patch.e7f5c5addee0@nixpkgs.nixlore.dev>
In-Reply-To: <573303@nixpkgs.nixlore.dev>
References: <573303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573303/commits/e7f5c5addee0eed02c0bbebf6d29f4bf23044104
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcec/package.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libcec/package.nix b/pkgs/by-name/li/libcec/package.nix
index a0ea718d604a..38e85a0ebd4c 100644
--- a/pkgs/by-name/li/libcec/package.nix
+++ b/pkgs/by-name/li/libcec/package.nix
@@ -36,7 +36,11 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     cmake
   ]
-  ++ lib.optional pythonSupport swig;
+  ++ lib.optionals pythonSupport [
+    swig
+    python3.pkgs.wrapPython
+  ];
+
   buildInputs = [
     libcec_platform
   ]
@@ -51,9 +55,17 @@ stdenv.mkDerivation (finalAttrs: {
     "-DHAVE_LINUX_API=1"
   ];
 
+  # pyCecClient uses incorrect import path since:
+  # https://github.com/Pulse-Eight/libcec/pull/655/changes
+  #
+  # Apparently the change was intended to fix ubuntu & windows
+  # packages, so we manually revert it for our use case
   postFixup = lib.optionalString pythonSupport ''
     moveToOutput "lib/${python3.libPrefix}" "$python"
     moveToOutput "bin/pyCecClient" "$python_bin"
+    substituteInPlace "$python_bin/bin/pyCecClient" \
+      --replace-fail 'from cec import cec' 'import cec'
+    wrapPythonProgramsIn "$python_bin" "$python"
   '';
 
   outputs = [
