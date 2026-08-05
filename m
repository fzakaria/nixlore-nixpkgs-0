From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] mkSignedPackages: init
Date: Wed, 05 Aug 2026 02:31:59 +0000
Message-ID: <549373.patch.4bb9adb77c3e@nixpkgs.nixlore.dev>
In-Reply-To: <549373@nixpkgs.nixlore.dev>
References: <549373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549373/commits/4bb9adb77c3efc84257202a4f7a9a7bf2bc053c4
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/OWNERS                                    |  1 +
 pkgs/misc/signed-packages/by-name/.gitignore |  0
 pkgs/misc/signed-packages/default.nix        | 62 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 +
 4 files changed, 65 insertions(+)
 create mode 100644 pkgs/misc/signed-packages/by-name/.gitignore
 create mode 100644 pkgs/misc/signed-packages/default.nix

diff --git a/ci/OWNERS b/ci/OWNERS
index 573f7604ea0f..88787ed8a6e9 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -531,3 +531,4 @@ pkgs/by-name/wa/warp-terminal/  @emilytrau @imadnyc @4evy @johnrtitor
 
 # Boot security
 /pkgs/by-name/au/autopen    @NixOS/boot-security
+/pkgs/misc/signed-packages  @NixOS/boot-security
diff --git a/pkgs/misc/signed-packages/by-name/.gitignore b/pkgs/misc/signed-packages/by-name/.gitignore
new file mode 100644
index 000000000000..e69de29bb2d1
diff --git a/pkgs/misc/signed-packages/default.nix b/pkgs/misc/signed-packages/default.nix
new file mode 100644
index 000000000000..248eb703d948
--- /dev/null
+++ b/pkgs/misc/signed-packages/default.nix
@@ -0,0 +1,62 @@
+let
+  autoCalledPackages = import ../../top-level/by-name-overlay.nix ./by-name;
+in
+
+{
+  lib,
+  newScope,
+}:
+
+{
+  uefiSigningKey,
+  uefiCertificate,
+}:
+
+let
+  inherit (lib)
+    extends
+    functionArgs
+    isFunction
+    makeScope
+    setFunctionArgs
+    ;
+in
+
+makeScope newScope (
+  self:
+  let
+    # This allows packages in this scope to take `uefiSigningKey` as an
+    # argument without leaking it outside of the scope.
+    withSigningKey =
+      fn:
+      let
+        f = if isFunction fn then fn else import fn;
+        fArgs = functionArgs f;
+      in
+      if fArgs ? uefiSigningKey then
+        setFunctionArgs (args: f (args // { inherit uefiSigningKey; })) (
+          removeAttrs fArgs [ "uefiSigningKey" ]
+        )
+      else
+        f;
+
+    private =
+      extends autoCalledPackages
+        (_self: {
+          inherit uefiCertificate;
+        })
+        (
+          private
+          // self
+          // {
+            callPackage =
+              assert self.uefiCertificate.verificationKey == uefiSigningKey.verificationKey;
+              fn: self.callPackage (withSigningKey fn);
+          }
+        );
+  in
+  removeAttrs private [
+    "_internalCallByNamePackageFile"
+    "callPackage"
+  ]
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5e7726cb782c..247ee600e060 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -759,6 +759,8 @@ with pkgs;
   mkShell = callPackage ../build-support/mkshell { };
   mkShellNoCC = mkShell.override { stdenv = stdenvNoCC; };
 
+  mkSignedPackages = callPackage ../misc/signed-packages { };
+
   nixBufferBuilders = import ../applications/editors/emacs/build-support/buffer.nix {
     inherit lib writeText;
     inherit (emacs.pkgs) inherit-local;
