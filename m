From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/31] emacs: add unwrapped test
Date: Mon, 28 Sep 2026 02:03:08 +0000
Message-ID: <567720.patch.86ba3b3e74e6@nixpkgs.nixlore.dev>
In-Reply-To: <567720@nixpkgs.nixlore.dev>
References: <567720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567720/commits/86ba3b3e74e6e46dc40ba31e1aef42d625374d89
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emacs/build-support/tests/unwrapped.nix   | 33 +++++++++++++++++++
 .../applications/editors/emacs/make-emacs.nix |  3 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/applications/editors/emacs/build-support/tests/unwrapped.nix

diff --git a/pkgs/applications/editors/emacs/build-support/tests/unwrapped.nix b/pkgs/applications/editors/emacs/build-support/tests/unwrapped.nix
new file mode 100644
index 000000000000..a9ac70dcc384
--- /dev/null
+++ b/pkgs/applications/editors/emacs/build-support/tests/unwrapped.nix
@@ -0,0 +1,33 @@
+{
+  runCommand,
+  emacs,
+  writeShellApplication,
+}:
+
+let
+  run-test = writeShellApplication {
+    name = "run-test";
+    runtimeInputs = [
+      emacs
+    ];
+    runtimeEnv = {
+      EMACS_TEST_VERBOSE = 1; # make ERT output verbose
+    };
+    text = ''
+      emacs --batch \
+        --load=${./with-packages.el} \
+        --eval="(ert-run-tests-batch-and-exit '(tag :shared-with-unwrapped))"
+    '';
+  };
+in
+runCommand "test-emacs-unwrapped"
+  {
+    nativeBuildInputs = [
+      run-test
+    ];
+  }
+  ''
+    run-test
+
+    touch $out
+  ''
diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
index fc7017769db0..346bfcd98824 100644
--- a/pkgs/applications/editors/emacs/make-emacs.nix
+++ b/pkgs/applications/editors/emacs/make-emacs.nix
@@ -488,6 +488,9 @@ stdenv.mkDerivation (finalAttrs: {
       withPackages = callPackage ./build-support/tests/with-packages.nix {
         emacs = finalAttrs.finalPackage;
       };
+      unwrapped = callPackage ./build-support/tests/unwrapped.nix {
+        emacs = finalAttrs.finalPackage;
+      };
     };
   };
 
