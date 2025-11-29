From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] emacsPackages.tramp: work around build failure
Date: Sat, 29 Nov 2025 21:42:50 +0000
Message-ID: <466392.patch.e6bb54a33e18@nixpkgs.nixlore.dev>
In-Reply-To: <466392@nixpkgs.nixlore.dev>
References: <466392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466392/commits/e6bb54a33e186ea847333075f639cb99b60924ed
X-GitHub-Login: stupidcomputer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../elisp-packages/elpa-common-overrides.nix  | 25 +++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/elpa-common-overrides.nix b/pkgs/applications/editors/emacs/elisp-packages/elpa-common-overrides.nix
index 9a473c284415..3074bd44c18e 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/elpa-common-overrides.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/elpa-common-overrides.nix
@@ -273,6 +273,31 @@ in
 
   tle = null; # builtin
 
+  # test/resources/foo.iso/ is introduced in 2.8.0.4
+  # it causes a build error: "Package does not untar cleanly into directory tramp-2.8.0.4/"
+  # delete it as a workaround
+  # minimal reproducing example:
+  #   (let ((file "/path/to/tramp-2.8.0.4.tar"))
+  #   (with-temp-buffer
+  #     (insert-file-contents-literally file)
+  #     (tar-mode)
+  #     (let ((pkg-desc (package-tar-file-info)))
+  #       (package-unpack pkg-desc))))
+  # only the first run errors, the second run works well, seems like an Emacs bug
+  tramp = super.tramp.overrideAttrs (old: {
+    dontUnpack = false;
+    postUnpack =
+      old.postUnpack or ""
+      + "\n"
+      + ''
+        local content_directory=$(echo tramp-*)
+        rm --verbose --recursive $content_directory/test
+        src=$PWD/$content_directory.tar
+        tar --create --verbose --file=$src $content_directory
+        rm --verbose --recursive $content_directory/*
+      '';
+  });
+
   # kv is required in triples-test.el
   # Alternatively, we can delete that file.  But adding a dependency is easier.
   triples = addPackageRequires super.triples [ self.kv ];
