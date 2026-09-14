From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] emacs: test existing FONTCONFIG_FILE in withPackages test
Date: Mon, 14 Sep 2026 11:26:18 +0000
Message-ID: <563175.patch.4d6c1a07a51c@nixpkgs.nixlore.dev>
In-Reply-To: <563175@nixpkgs.nixlore.dev>
References: <563175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563175/commits/4d6c1a07a51c111876a0651428ce20b96eb9f5cb
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emacs/build-support/tests/with-packages.el     |  1 +
 .../emacs/build-support/tests/with-packages.nix    | 14 ++++++++++++++
 2 files changed, 15 insertions(+)

diff --git a/pkgs/applications/editors/emacs/build-support/tests/with-packages.el b/pkgs/applications/editors/emacs/build-support/tests/with-packages.el
index 44876ebbd1e8..ae97562e15b0 100644
--- a/pkgs/applications/editors/emacs/build-support/tests/with-packages.el
+++ b/pkgs/applications/editors/emacs/build-support/tests/with-packages.el
@@ -299,6 +299,7 @@ This is a regression test for URL `https://github.com/NixOS/nixpkgs/pull/538964'
 (define-with-packages-non-batch-ert-test
     with-packages-fonts-of-requested-packages-are-available
   :expected-result (if (eq system-type 'darwin) :failed :passed)
+  :tags '(:font)
   ;; Skip if this Emacs cannot create graphical frames.
   (skip-unless (fboundp 'x-create-frame)))
 
diff --git a/pkgs/applications/editors/emacs/build-support/tests/with-packages.nix b/pkgs/applications/editors/emacs/build-support/tests/with-packages.nix
index 71d6beb7cf76..81d19a0b11c8 100644
--- a/pkgs/applications/editors/emacs/build-support/tests/with-packages.nix
+++ b/pkgs/applications/editors/emacs/build-support/tests/with-packages.nix
@@ -8,6 +8,7 @@
   writeShellApplication,
   hack-font,
   xvfb-run,
+  writeText,
 }:
 
 let
@@ -66,8 +67,19 @@ let
       emacs --batch --load=with-packages \
         --eval="(setq with-packages-non-batch-emacs-socket \"$nonBatchEmacsSocket\")" \
         --eval="(ert-run-tests-batch-and-exit $testSelector)"
+
+      emacsclient --socket-name="$nonBatchEmacsSocket" --eval "(kill-emacs)"
     '';
   };
+  fontconfigFileWithXdgFonts = writeText "fontconfig-include-fonts-in-xdg-dirs.conf" ''
+    <?xml version="1.0"?>
+    <!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+    <fontconfig>
+      <description>An example config including fonts in xdg dirs</description>
+      <dir prefix="xdg">fonts</dir>
+      <include ignore_missing="yes">/etc/fonts/fonts.conf</include>
+    </fontconfig>
+  '';
 in
 runCommand "test-emacs-withPackages-wrapper"
   {
@@ -79,5 +91,7 @@ runCommand "test-emacs-withPackages-wrapper"
   ''
     xvfb-run -- env --unset=FONTCONFIG_FILE run-test
 
+    xvfb-run -- env FONTCONFIG_FILE=${fontconfigFileWithXdgFonts} run-test "'(tag :font)"
+
     touch $out
   ''
