From: "Gerhard Schwanzer" <geri@sdf.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dolibarr: fix CVE-2026-81728 and CVE-2026-82633
Date: Tue, 01 Sep 2026 06:37:18 +0000
Message-ID: <558698.patch.5d53f7125d45@nixpkgs.nixlore.dev>
In-Reply-To: <558698@nixpkgs.nixlore.dev>
References: <558698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558698/commits/5d53f7125d453c62b38d6f38493506c5f4a91662
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi coding agent / Mika (OpenAI gpt-5.6-sol)
Not-cherry-picked-because: master is already fixed by Dolibarr 24.0.0
---
 pkgs/by-name/do/dolibarr/CVE-2026-81728.patch | 241 ++++++++++++++++++
 pkgs/by-name/do/dolibarr/package.nix          |  12 +
 2 files changed, 253 insertions(+)
 create mode 100644 pkgs/by-name/do/dolibarr/CVE-2026-81728.patch

diff --git a/pkgs/by-name/do/dolibarr/CVE-2026-81728.patch b/pkgs/by-name/do/dolibarr/CVE-2026-81728.patch
new file mode 100644
index 000000000000..21e73107c623
--- /dev/null
+++ b/pkgs/by-name/do/dolibarr/CVE-2026-81728.patch
@@ -0,0 +1,241 @@
+--- a/htdocs/core/modules/import/import_csv.modules.php
++++ b/htdocs/core/modules/import/import_csv.modules.php
+@@ -891,38 +891,53 @@
+ 						$insertdone = false;
+ 
+ 						$is_table_category_link = false;
+-						$fname = 'rowid';
++						$sanitizedfname = 'rowid';
+ 						if (strpos($tablename, '_categorie_') !== false) {
+ 							$is_table_category_link = true;
+-							$fname = '*';
++							$sanitizedfname = '*';
+ 						}
+ 
+ 						if (!empty($updatekeys)) {
+ 							// We do SELECT to get the rowid, if we already have the rowid, it's to be used below for related tables (extrafields)
+ 
+ 							if (empty($lastinsertid)) {	// No insert done yet for a parent table
+-								$sqlSelect = "SELECT ".$fname." FROM ".$tablename;
++								$sqlSelect = "SELECT ".$sanitizedfname." FROM ".$this->db->sanitize($tablename);
+ 								$data = array_combine($listfields, $listvalues);
+ 								$where = array();	// filters to forge SQL request
+ 								$filters = array();	// filters to forge output error message
+ 								foreach ($updatekeys as $key) {
++									if (!is_array($objimport->array_import_updatekeys[0]) || !array_key_exists($key, $objimport->array_import_updatekeys[0])) {
++										$this->errors[$error]['lib'] = 'You try to search duplicates on field '.dol_string_nohtmltag($key).' that is not an allowed field.';
++										$this->errors[$error]['type'] = 'UPDATEKEYBADCOLUMN';
++										$error++;
++										break;
++									}
+ 									$col = $objimport->array_import_updatekeys[0][$key];
+-									$key = preg_replace('/^.*\./i', '', $key);
+-									if (isModEnabled("socialnetworks") && strpos($key, "socialnetworks") !== false) {
+-										$tmp = explode("_", $key);
+-										$key = $tmp[0];
++									$keyfordata = preg_replace('/^.*\./i', '', $key);
++									$keyfordata = preg_replace('/[^a-zA-Z0-9\._]/', '', $keyfordata);
++
++									if (isModEnabled("socialnetworks") && strpos($keyfordata, "socialnetworks") !== false) {
++										$tmp = explode("_", $keyfordata);
++										$keyfordata = $tmp[0];
+ 										$socialnetwork = $tmp[1];
+-										$jsondata = $data[$key];
++										$jsondata = $data[$keyfordata];
+ 										$json = json_decode($jsondata);
+ 										$stringtosearch = json_encode($socialnetwork).':'.json_encode($json->$socialnetwork);
+ 										//var_dump($stringtosearch);
+ 										//var_dump($this->db->escape($stringtosearch));	// This provide a value for sql string (but not for a like)
+-										$where[] = $key." LIKE '%".$this->db->escape($this->db->escapeforlike($stringtosearch))."%'";
++										$where[] = $this->db->sanitize($keyfordata)." LIKE '%".$this->db->escape($this->db->escapeforlike($stringtosearch))."%'";
+ 										$filters[] = $col." LIKE '%".$this->db->escape($this->db->escapeforlike($stringtosearch))."%'";
+ 										//var_dump($where[1]); // This provide a value for sql string inside a like
+ 									} else {
+-										$where[] = $key.' = '.$data[$key];
+-										$filters[] = $col.' = '.$data[$key];
++										$sanitizedvalue = $data[$keyfordata];
++										if ((string) $sanitizedvalue === '') {
++											$this->errors[$error]['lib'] = 'You request to search duplicates on field '.$keyfordata.' but no value was provided for this field on this line.';
++											$this->errors[$error]['type'] = 'UPDATEKEYBADVALUE';
++											$error++;
++										} else {
++											$where[] = $this->db->sanitize($keyfordata)." = ".$sanitizedvalue;
++											$filters[] = $col." = ".$sanitizedvalue;
++										}
+ 									}
+ 								}
+ 								if (!empty($tablewithentity_cache[$tablename])) {
+@@ -931,29 +946,31 @@
+ 								}
+ 								$sqlSelect .= " WHERE ".implode(' AND ', $where);
+ 
+-								$resql = $this->db->query($sqlSelect);
+-								if ($resql) {
+-									$num_rows = $this->db->num_rows($resql);
+-									if ($num_rows == 1) {
+-										$res = $this->db->fetch_object($resql);
+-										$lastinsertid = $res->rowid;
+-										$keyfield = 'rowid';
+-										if ($is_table_category_link) {
+-											$lastinsertid = 'linktable';
+-										} // used to apply update on tables like llx_categorie_product and avoid being blocked for all file content if at least one entry already exists
+-										$last_insert_id_array[$tablename] = $lastinsertid;
+-									} elseif ($num_rows > 1) {
+-										$this->errors[$error]['lib'] = $langs->trans('MultipleRecordFoundWithTheseFilters', implode(', ', $filters));
++								if (!$error) {
++									$resql = $this->db->query($sqlSelect);
++									if ($resql) {
++										$num_rows = $this->db->num_rows($resql);
++										if ($num_rows == 1) {
++											$res = $this->db->fetch_object($resql);
++											$lastinsertid = $res->rowid;
++											$keyfield = 'rowid';
++											if ($is_table_category_link) {
++												$lastinsertid = 'linktable';
++											} // used to apply update on tables like llx_categorie_product and avoid being blocked for all file content if at least one entry already exists
++											$last_insert_id_array[$tablename] = $lastinsertid;
++										} elseif ($num_rows > 1) {
++											$this->errors[$error]['lib'] = $langs->trans('MultipleRecordFoundWithTheseFilters', implode(', ', $filters));
++											$this->errors[$error]['type'] = 'SQL';
++											$error++;
++										} else {
++											// No record found with filters, insert will be tried below
++										}
++									} else {
++										//print 'E';
++										$this->errors[$error]['lib'] = $this->db->lasterror();
+ 										$this->errors[$error]['type'] = 'SQL';
+ 										$error++;
+-									} else {
+-										// No record found with filters, insert will be tried below
+ 									}
+-								} else {
+-									//print 'E';
+-									$this->errors[$error]['lib'] = $this->db->lasterror();
+-									$this->errors[$error]['type'] = 'SQL';
+-									$error++;
+ 								}
+ 							} else {
+ 								// We have a last INSERT ID (got by previous pass), so we check if we have a row referencing this foreign key.
+--- a/htdocs/core/modules/import/import_xlsx.modules.php
++++ b/htdocs/core/modules/import/import_xlsx.modules.php
+@@ -970,17 +970,17 @@
+ 						$insertdone = false;
+ 
+ 						$is_table_category_link = false;
+-						$fname = 'rowid';
++						$sanitizedfname = 'rowid';
+ 						if (strpos($tablename, '_categorie_') !== false) {
+ 							$is_table_category_link = true;
+-							$fname = '*';
++							$sanitizedfname = '*';
+ 						}
+ 
+ 						if (!empty($updatekeys)) {
+ 							// We do SELECT to get the rowid, if we already have the rowid, it's to be used below for related tables (extrafields)
+ 
+ 							if (empty($lastinsertid)) {	// No insert done yet for a parent table
+-								$sqlSelect = "SELECT ".$fname." FROM " . $tablename;
++								$sqlSelect = "SELECT ".$sanitizedfname." FROM " . $this->db->sanitize($tablename);
+ 
+ 								$data = array_combine($listfields, $listvalues);
+ 
+@@ -989,23 +989,38 @@
+ 								'@phan-var string[] $where';
+ 								$filters = array();	// filters to forge output error message
+ 								foreach ($updatekeys as $key) {
++									if (!is_array($objimport->array_import_updatekeys[0]) || !array_key_exists($key, $objimport->array_import_updatekeys[0])) {
++										$this->errors[$error]['lib'] = 'You try to search duplicates on field '.dol_string_nohtmltag($key).' that is not an allowed field.';
++										$this->errors[$error]['type'] = 'UPDATEKEYBADCOLUMN';
++										$error++;
++										break;
++									}
+ 									$col = $objimport->array_import_updatekeys[0][$key];
+-									$key = preg_replace('/^.*\./i', '', $key);
+-									if (isModEnabled("socialnetworks") && strpos($key, "socialnetworks") !== false) {
+-										$tmp = explode("_", $key);
+-										$key = $tmp[0];
++									$keyfordata = preg_replace('/^.*\./i', '', $key);
++									$keyfordata = preg_replace('/[^a-zA-Z0-9\._]/', '', $keyfordata);
++
++									if (isModEnabled("socialnetworks") && strpos($keyfordata, "socialnetworks") !== false) {
++										$tmp = explode("_", $keyfordata);
++										$keyfordata = $tmp[0];
+ 										$socialnetwork = $tmp[1];
+-										$jsondata = $data[$key];
++										$jsondata = $data[$keyfordata];
+ 										$json = json_decode($jsondata);
+ 										$stringtosearch = json_encode($socialnetwork).':'.json_encode($json->$socialnetwork);
+ 										//var_dump($stringtosearch);
+ 										//var_dump($this->db->escape($stringtosearch));	// This provide a value for sql string (but not for a like)
+-										$where[] = $key." LIKE '%".$this->db->escape($this->db->escapeforlike($stringtosearch))."%'";
++										$where[] = $this->db->sanitize($keyfordata)." LIKE '%".$this->db->escape($this->db->escapeforlike($stringtosearch))."%'";
+ 										$filters[] = $col." LIKE '%".$this->db->escape($this->db->escapeforlike($stringtosearch))."%'";
+ 										//var_dump($where[1]); // This provide a value for sql string inside a like
+ 									} else {
+-										$where[] = $key.' = '.$data[$key];
+-										$filters[] = $col.' = '.$data[$key];
++										$sanitizedvalue = $data[$keyfordata];
++										if ((string) $sanitizedvalue === '') {
++											$this->errors[$error]['lib'] = 'You request to search duplicates on field '.$keyfordata.' but no value was provided for this field on this line.';
++											$this->errors[$error]['type'] = 'UPDATEKEYBADVALUE';
++											$error++;
++										} else {
++											$where[] = $this->db->sanitize($keyfordata)." = ".$sanitizedvalue;
++											$filters[] = $col." = ".$sanitizedvalue;
++										}
+ 									}
+ 								}
+ 								if (!empty($tablewithentity_cache[$tablename])) {
+@@ -1014,29 +1029,31 @@
+ 								}
+ 								$sqlSelect .= " WHERE " . implode(' AND ', $where);
+ 
+-								$resql = $this->db->query($sqlSelect);
+-								if ($resql) {
+-									$num_rows = $this->db->num_rows($resql);
+-									if ($num_rows == 1) {
+-										$res = $this->db->fetch_object($resql);
+-										$lastinsertid = $res->rowid;
+-										$keyfield = 'rowid';
+-										if ($is_table_category_link) {
+-											$lastinsertid = 'linktable';
+-										} // used to apply update on tables like llx_categorie_product and avoid being blocked for all file content if at least one entry already exists
+-										$last_insert_id_array[$tablename] = $lastinsertid;
+-									} elseif ($num_rows > 1) {
+-										$this->errors[$error]['lib'] = $langs->trans('MultipleRecordFoundWithTheseFilters', implode(', ', $filters));
++								if (!$error) {
++									$resql = $this->db->query($sqlSelect);
++									if ($resql) {
++										$num_rows = $this->db->num_rows($resql);
++										if ($num_rows == 1) {
++											$res = $this->db->fetch_object($resql);
++											$lastinsertid = $res->rowid;
++											$keyfield = 'rowid';
++											if ($is_table_category_link) {
++												$lastinsertid = 'linktable';
++											} // used to apply update on tables like llx_categorie_product and avoid being blocked for all file content if at least one entry already exists
++											$last_insert_id_array[$tablename] = $lastinsertid;
++										} elseif ($num_rows > 1) {
++											$this->errors[$error]['lib'] = $langs->trans('MultipleRecordFoundWithTheseFilters', implode(', ', $filters));
++											$this->errors[$error]['type'] = 'SQL';
++											$error++;
++										} else {
++											// No record found with filters, insert will be tried below
++										}
++									} else {
++										//print 'E';
++										$this->errors[$error]['lib'] = $this->db->lasterror();
+ 										$this->errors[$error]['type'] = 'SQL';
+ 										$error++;
+-									} else {
+-										// No record found with filters, insert will be tried below
+ 									}
+-								} else {
+-									//print 'E';
+-									$this->errors[$error]['lib'] = $this->db->lasterror();
+-									$this->errors[$error]['type'] = 'SQL';
+-									$error++;
+ 								}
+ 							} else {
+ 								// We have a last INSERT ID (got by previous pass), so we check if we have a row referencing this foreign key.
diff --git a/pkgs/by-name/do/dolibarr/package.nix b/pkgs/by-name/do/dolibarr/package.nix
index 658a78085a9d..31752b2ed7f3 100644
--- a/pkgs/by-name/do/dolibarr/package.nix
+++ b/pkgs/by-name/do/dolibarr/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   nixosTests,
   stateDir ? "/var/lib/dolibarr",
 }:
@@ -17,6 +18,17 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-YJKTaLGaILhCFREtAgmX+vzhXIKp0DIj6jn7TtqtFB4=";
   };
 
+  patches = [
+    # Remove when updating to Dolibarr 24.0.0 or a 23.x release containing 24b1b99c89c7.
+    ./CVE-2026-81728.patch
+    # Remove when updating to Dolibarr 24.0.0 or a 23.x release containing fd478850f823.
+    (fetchpatch {
+      name = "CVE-2026-82633.patch";
+      url = "https://github.com/Dolibarr/dolibarr/commit/fd478850f823e27c672300acb4b02baeef79aef1.patch";
+      hash = "sha256-OkkQh06r9vnyP/02VIg7ZexT4AQit3rYEgiUC/qnXbg=";
+    })
+  ];
+
   dontBuild = true;
 
   postPatch = ''
