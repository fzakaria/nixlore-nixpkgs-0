From: "Moritz Heidkamp" <moritz@twoticketsplease.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] chickenPackages.chickenEggs: Adapt update script to infrastructure changes
Date: Wed, 13 Aug 2025 19:10:11 +0000
Message-ID: <433457.patch.ce4514fddcb0@nixpkgs.nixlore.dev>
In-Reply-To: <433457@nixpkgs.nixlore.dev>
References: <433457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433457/commits/ce4514fddcb0e45ac00f3913380662396e327f87
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to the onslaught of LLM crawlers, the CHICKEN project can no longer provide the `gitweb`
service. The update script relied on that service to fetch a tarball of latest egg
releases. Instead, the CHICKEN project now provides an index file via HTTPS which contains all known
egg releases at the time. Unlike the `eggs-5-latest` repository, it doesn't contain all the metadata
we need to generate `deps.toml`, but since we need to fetch the egg tarballs anyway to calculate
their hashes, we can instead extract it from there.

I made an effort to keep the order of eggs stable to keep the diff focused.
---
 .../compilers/chicken/5/read-egg-index.scm    | 64 +++++++++++++++++++
 .../development/compilers/chicken/5/update.sh | 48 ++++++++++----
 2 files changed, 100 insertions(+), 12 deletions(-)
 create mode 100644 pkgs/development/compilers/chicken/5/read-egg-index.scm

diff --git a/pkgs/development/compilers/chicken/5/read-egg-index.scm b/pkgs/development/compilers/chicken/5/read-egg-index.scm
new file mode 100644
index 000000000000..382776a52bc3
--- /dev/null
+++ b/pkgs/development/compilers/chicken/5/read-egg-index.scm
@@ -0,0 +1,64 @@
+(import (chicken io)
+        (chicken irregex)
+        (chicken sort)
+        (chicken string))
+
+(let ((format-version (read (current-input-port))))
+  (when (not (equal? "2" format-version))
+    (error (string-append "Only supported index format version is 2 but got " format-version))))
+
+;; Copied from chicken-install.scm since it's unfortunately not exported by a core module anymore
+(define (version>=? v1 v2)
+  (define (version->list v)
+    (map (lambda (x) (or (string->number x) x))
+	 (irregex-split "[-\\._]" (->string v))))
+  (let loop ((p1 (version->list v1))
+	     (p2 (version->list v2)))
+    (cond ((null? p1) (null? p2))
+	  ((null? p2))
+	  ((number? (car p1))
+	   (and (number? (car p2))
+		(or (> (car p1) (car p2))
+		    (and (= (car p1) (car p2))
+			 (loop (cdr p1) (cdr p2))))))
+	  ((number? (car p2)))
+	  ((string>? (car p1) (car p2)))
+	  (else
+	   (and (string=? (car p1) (car p2))
+		(loop (cdr p1) (cdr p2)))))))
+
+(define egg-name car)
+(define egg-version cadr)
+(define egg-sha1 cadddr)
+
+(define latest-releases
+  (let loop ((eggs '()))
+    (let ((egg (read)))
+      (if (eof-object? egg)
+          eggs
+          (let* ((name (egg-name egg))
+                 (existing (assq name eggs)))
+            (loop (if (or (not existing)
+                          (version>=? (egg-version egg)
+                                      (egg-version existing)))
+                      (alist-update! name (cdr egg) eggs)
+                      eggs)))))))
+
+(define (string-prefix? a b)
+  (let ((i (substring-index a b)))
+    (and i (zero? i))))
+
+(for-each
+ (lambda  (egg)
+   (print (egg-name egg)
+          "\t"
+          (egg-version egg)
+          "\t"
+          (egg-sha1 egg)))
+ (sort latest-releases
+       (lambda (a b)
+         (let ((a (symbol->string (egg-name a)))
+               (b (symbol->string (egg-name b))))
+           (or (string-prefix? (string-append b "-") a)
+               (and (not (string-prefix? (string-append a "-") b))
+                    (string<? a b)))))))
diff --git a/pkgs/development/compilers/chicken/5/update.sh b/pkgs/development/compilers/chicken/5/update.sh
index 2dcceef456dd..2cc05f21b573 100755
--- a/pkgs/development/compilers/chicken/5/update.sh
+++ b/pkgs/development/compilers/chicken/5/update.sh
@@ -1,16 +1,40 @@
 #!/usr/bin/env nix-shell
-#! nix-shell -I nixpkgs=../../../../.. -i ysh -p oils-for-unix chicken
+#! nix-shell -I nixpkgs=../../../../.. -i ysh -p oils-for-unix chickenPackages_5.chicken nix gzip gnutar
 
-setglobal ENV.URL_PREFIX="https://code.call-cc.org/egg-tarballs/5/"
-cd $(nix-prefetch-url \
-     'https://code.call-cc.org/cgi-bin/gitweb.cgi?p=eggs-5-latest.git;a=snapshot;h=master;sf=tgz' \
-     --name chicken-eggs-5-latest --unpack --print-path | tail -1)
+const egg_base_url = "https://code.call-cc.org/egg-tarballs/5/"
+
+const _, index_file = \
+      @(nix-prefetch-url \
+          'https://code.call-cc.org/egg-tarballs/5/index.gz' \
+          --name chicken-eggs-5-index \
+          --print-path)
 
 echo "# THIS IS A GENERATED FILE.  DO NOT EDIT!" > $_this_dir/deps.toml
-for i, item in */*/*.egg {
-  setglobal ENV.EGG_NAME=$(dirname $(dirname $item))
-  setglobal ENV.EGG_VERSION=$(basename $(dirname $item))
-  setglobal ENV.EGG_URL="$[ENV.URL_PREFIX]$[ENV.EGG_NAME]/$[ENV.EGG_NAME]-$[ENV.EGG_VERSION].tar.gz"
-  setglobal ENV.EGG_SHA256=$(nix-prefetch-url $[ENV.EGG_URL])
-  csi -s $_this_dir/read-egg.scm < $item
-} >> $_this_dir/deps.toml
+
+gzip -dc $index_file |
+  csi -s $_this_dir/read-egg-index.scm |
+  for egg in (io.stdin) {
+    const egg_name, egg_version, egg_sha1 = split(egg, b'\t')
+    const egg_url = "${egg_base_url}${egg_name}/${egg_name}-${egg_version}.tar.gz"
+
+    const _, egg_tarball = \
+          @(nix-prefetch-url $egg_url \
+                             $egg_sha1 \
+                             --type sha1 \
+                             --name "${egg_name}.tar.gz" \
+                             --print-path)
+
+    const egg_sha256 = \
+          $(nix-hash \
+              --type sha256 \
+              --base32 \
+              --flat \
+              $egg_tarball)
+
+    tar xOf $egg_tarball "${egg_name}-${egg_version}/${egg_name}.egg" | (
+      EGG_NAME=$egg_name \
+        EGG_SHA256=$egg_sha256 \
+        EGG_VERSION=$egg_version \
+        csi -s $_this_dir/read-egg.scm
+    )
+  } >> $_this_dir/deps.toml
