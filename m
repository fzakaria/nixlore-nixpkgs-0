From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] php84: enable reproducible phars
Date: Fri, 21 Nov 2025 17:16:19 +0000
Message-ID: <463814.patch.650fc415903b@nixpkgs.nixlore.dev>
In-Reply-To: <463814@nixpkgs.nixlore.dev>
References: <463814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463814/commits/650fc415903b6e564e38d53141e4304b3192d691
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Imported from https://codeberg.org/stagex/stagex/src/branch/staging/packages/core/php-zts

Credits to https://codeberg.org/zeroware
---
 .../php/file-order-phar-pack.patch            | 12 +++
 pkgs/development/interpreters/php/generic.nix |  7 ++
 .../php/remove-timestamps-from-phar.patch     | 82 +++++++++++++++++++
 3 files changed, 101 insertions(+)
 create mode 100644 pkgs/development/interpreters/php/file-order-phar-pack.patch
 create mode 100644 pkgs/development/interpreters/php/remove-timestamps-from-phar.patch

diff --git a/pkgs/development/interpreters/php/file-order-phar-pack.patch b/pkgs/development/interpreters/php/file-order-phar-pack.patch
new file mode 100644
index 000000000000..1877d1dca0b7
--- /dev/null
+++ b/pkgs/development/interpreters/php/file-order-phar-pack.patch
@@ -0,0 +1,12 @@
+diff --git a/ext/phar/Makefile.frag b/ext/phar/Makefile.frag
+--- a/ext/phar/Makefile.frag
++++ b/ext/phar/Makefile.frag
+@@ -45,7 +45,7 @@
+ 	if [ "$(TEST_PHP_EXECUTABLE_RES)" != 1 ]; then \
+ 		rm -f $(builddir)/phar.phar; \
+ 		rm -f $(srcdir)/phar.phar; \
+-		$(PHP_PHARCMD_EXECUTABLE) $(PHP_PHARCMD_SETTINGS) $(builddir)/phar.php pack -f $(builddir)/phar.phar -a pharcommand -c auto -p 0 -s $(srcdir)/phar/phar.php -h sha1 -b "$(PHP_PHARCMD_BANG)"  $(srcdir)/phar/; \
++		$(PHP_PHARCMD_EXECUTABLE) $(PHP_PHARCMD_SETTINGS) $(builddir)/phar.php pack -f $(builddir)/phar.phar -a pharcommand -c auto -p 0 -s $(srcdir)/phar/phar.php -h sha1 -b "$(PHP_PHARCMD_BANG)" -l 5 `ls -A $(srcdir)/phar/*`; \
+ 		chmod +x $(builddir)/phar.phar; \
+ 	else \
+ 		echo "Skipping phar.phar generating during cross compilation"; \
diff --git a/pkgs/development/interpreters/php/generic.nix b/pkgs/development/interpreters/php/generic.nix
index 849ea239eff3..88579a8157fa 100644
--- a/pkgs/development/interpreters/php/generic.nix
+++ b/pkgs/development/interpreters/php/generic.nix
@@ -10,6 +10,7 @@ let
       nixosTests,
       tests,
       fetchurl,
+      fetchpatch,
       makeBinaryWrapper,
       symlinkJoin,
       writeText,
@@ -356,6 +357,12 @@ let
             ]
             ++ lib.optionals (lib.versionAtLeast version "8.4") [
               ./fix-paths-php84.patch
+              # Make sure that Phar files are reproducible by removing timestamps (1/2)
+              # Patch source: https://codeberg.org/stagex/stagex/src/branch/staging/packages/core/php-zts
+              ./remove-timestamps-from-phar.patch
+              # Make sure that Phar files are reproducible by having deterministic sorting order (2/2)
+              # Patch source: https://codeberg.org/stagex/stagex/src/branch/staging/packages/core/php-zts
+              ./file-order-phar-pack.patch
             ]
             ++ extraPatches;
 
diff --git a/pkgs/development/interpreters/php/remove-timestamps-from-phar.patch b/pkgs/development/interpreters/php/remove-timestamps-from-phar.patch
new file mode 100644
index 000000000000..b4796a594657
--- /dev/null
+++ b/pkgs/development/interpreters/php/remove-timestamps-from-phar.patch
@@ -0,0 +1,82 @@
+diff --git a/ext/phar/tar.c b/ext/phar/tar.c
+--- a/ext/phar/tar.c
++++ b/ext/phar/tar.c
+@@ -972,7 +972,7 @@
+ 	char *buf, *signature, sigbuf[8];
+
+ 	entry.flags = PHAR_ENT_PERM_DEF_FILE;
+-	entry.timestamp = time(NULL);
++	entry.timestamp = source_date_epoch_time(NULL);
+ 	entry.is_modified = 1;
+ 	entry.is_crc_checked = 1;
+ 	entry.is_tar = 1;
+diff --git a/ext/phar/zip.c b/ext/phar/zip.c
+--- a/ext/phar/zip.c
++++ b/ext/phar/zip.c
+@@ -158,7 +158,7 @@
+ 	struct tm *tm, tmbuf;
+ 	time_t now;
+
+-	now = time(NULL);
++	now = source_date_epoch_time(NULL);
+ 	tm = php_localtime_r(&now, &tmbuf);
+
+ 	tm->tm_year = ((ddate>>9)&127) + 1980 - 1900;
+@@ -1271,7 +1271,7 @@
+
+ 	pass.error = &temperr;
+ 	entry.flags = PHAR_ENT_PERM_DEF_FILE;
+-	entry.timestamp = time(NULL);
++	entry.timestamp = source_date_epoch_time(NULL);
+ 	entry.is_modified = 1;
+ 	entry.is_zip = true;
+ 	entry.phar = phar;
+diff --git a/ext/phar/phar.c b/ext/phar/phar.c
+--- a/ext/phar/phar.c
++++ b/ext/phar/phar.c
+@@ -2965,7 +2965,7 @@
+ 			4: metadata-len
+ 			+: metadata
+ 		*/
+-		mytime = time(NULL);
++		mytime = source_date_epoch_time(NULL);
+ 		phar_set_32(entry_buffer, entry->uncompressed_filesize);
+ 		phar_set_32(entry_buffer+4, mytime);
+ 		phar_set_32(entry_buffer+8, entry->compressed_filesize);
+diff --git a/ext/phar/stream.c b/ext/phar/stream.c
+--- a/ext/phar/stream.c
++++ b/ext/phar/stream.c
+@@ -474,7 +474,7 @@
+ 	phar_entry_data *data = (phar_entry_data *) stream->abstract;
+
+ 	if (data->internal_file->is_modified) {
+-		data->internal_file->timestamp = time(0);
++		data->internal_file->timestamp = source_date_epoch_time(0);
+ 		phar_flush(data->phar, &error);
+ 		if (error) {
+ 			php_stream_wrapper_log_error(stream->wrapper, REPORT_ERRORS, "%s", error);
+diff --git a/ext/phar/phar_internal.h b/ext/phar/phar_internal.h
+--- a/ext/phar/phar_internal.h
++++ b/ext/phar/phar_internal.h
+@@ -323,6 +323,21 @@
+ 	return PHAR_G(cached_fp)[entry->phar->phar_pos].manifest[entry->manifest_pos].fp_type;
+ }
+
++static inline time_t source_date_epoch_time(time_t *tloc)
++{
++	const char *sde;
++	time_t ts;
++
++	tsrm_env_lock();
++	sde = getenv("SOURCE_DATE_EPOCH");
++	ts = (sde) ? strtoul(sde, NULL, 10) : time(0);
++	tsrm_env_unlock();
++	if (tloc) {
++		*tloc = ts;
++	}
++	return ts;
++}
++
+ #define PHAR_MIME_PHP '\0'
+ #define PHAR_MIME_PHPS '\1'
+ #define PHAR_MIME_OTHER '\2'
