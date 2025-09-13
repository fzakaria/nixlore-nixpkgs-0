From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] db{53,60,63,}: fix build against gcc 15
Date: Sat, 13 Sep 2025 15:26:52 +0000
Message-ID: <442648.patch.0caec9a7c78d@nixpkgs.nixlore.dev>
In-Reply-To: <442648@nixpkgs.nixlore.dev>
References: <442648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442648/commits/0caec9a7c78da1e026643f1c4d6d32dc0201c8d1
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/db/db-5.3.nix      |   1 +
 pkgs/development/libraries/db/db-6.0.nix      |   1 +
 pkgs/development/libraries/db/db-6.2.nix      |   1 +
 .../libraries/db/fix-gcc-15-build-5.3.patch   |  91 +++++++++++++++
 .../libraries/db/fix-gcc-15-build-6.0.patch   |  95 ++++++++++++++++
 .../libraries/db/fix-gcc-15-build-6.2.patch   | 105 ++++++++++++++++++
 6 files changed, 294 insertions(+)
 create mode 100644 pkgs/development/libraries/db/fix-gcc-15-build-5.3.patch
 create mode 100644 pkgs/development/libraries/db/fix-gcc-15-build-6.0.patch
 create mode 100644 pkgs/development/libraries/db/fix-gcc-15-build-6.2.patch

diff --git a/pkgs/development/libraries/db/db-5.3.nix b/pkgs/development/libraries/db/db-5.3.nix
index 77e9a1a04269..7e9ab6e87f50 100644
--- a/pkgs/development/libraries/db/db-5.3.nix
+++ b/pkgs/development/libraries/db/db-5.3.nix
@@ -15,6 +15,7 @@ import ./generic.nix (
       ./clang-5.3.patch
       ./CVE-2017-10140-cwd-db_config.patch
       ./darwin-mutexes.patch
+      ./fix-gcc-15-build-5.3.patch
     ];
   }
 )
diff --git a/pkgs/development/libraries/db/db-6.0.nix b/pkgs/development/libraries/db/db-6.0.nix
index f720ca180639..9fe98284310b 100644
--- a/pkgs/development/libraries/db/db-6.0.nix
+++ b/pkgs/development/libraries/db/db-6.0.nix
@@ -16,6 +16,7 @@ import ./generic.nix (
       ./clang-6.0.patch
       ./CVE-2017-10140-cwd-db_config.patch
       ./darwin-mutexes.patch
+      ./fix-gcc-15-build-6.0.patch
     ];
   }
 )
diff --git a/pkgs/development/libraries/db/db-6.2.nix b/pkgs/development/libraries/db/db-6.2.nix
index 2f573aaca1e9..df01ff0573fd 100644
--- a/pkgs/development/libraries/db/db-6.2.nix
+++ b/pkgs/development/libraries/db/db-6.2.nix
@@ -16,6 +16,7 @@ import ./generic.nix (
       ./clang-6.0.patch
       ./CVE-2017-10140-cwd-db_config.patch
       ./darwin-mutexes.patch
+      ./fix-gcc-15-build-6.2.patch
     ];
   }
 )
diff --git a/pkgs/development/libraries/db/fix-gcc-15-build-5.3.patch b/pkgs/development/libraries/db/fix-gcc-15-build-5.3.patch
new file mode 100644
index 000000000000..8bf7f1678b9a
--- /dev/null
+++ b/pkgs/development/libraries/db/fix-gcc-15-build-5.3.patch
@@ -0,0 +1,91 @@
+--- a/src/env/env_config.c	2013-09-09 17:35:08.000000000 +0200
++++ b/src/env/env_config.c	2025-09-13 16:58:48.089015942 +0200
+@@ -72,47 +72,47 @@
+  *	set_tas_spins		mutex_set_tas_spins
+  */
+ static const CFG_DESC config_descs[] = {
+-    { "add_data_dir",		CFG_STRING,	__env_add_data_dir	},
+-    { "db_data_dir",		CFG_STRING,	__env_set_data_dir	},
+-    { "db_log_dir",		CFG_STRING,	__log_set_lg_dir	},
+-    { "db_tmp_dir",		CFG_STRING,	__env_set_tmp_dir	},
+-    { "mutex_set_align",	CFG_UINT,	__mutex_set_align	},
+-    { "mutex_set_increment",	CFG_UINT,	__mutex_set_increment	},
+-    { "mutex_set_init",		CFG_UINT,	__mutex_set_init	},
+-    { "mutex_set_max",		CFG_UINT,	__mutex_set_max		},
+-    { "mutex_set_tas_spins",	CFG_UINT,	__mutex_set_tas_spins	},
+-    { "rep_set_clockskew",	CFG_2UINT,	__rep_set_clockskew	},
+-    { "rep_set_limit",		CFG_2UINT,	__rep_set_limit		},
+-    { "rep_set_nsites",		CFG_UINT,	__rep_set_nsites_pp	},
+-    { "rep_set_priority",	CFG_UINT,	__rep_set_priority	},
+-    { "rep_set_request",	CFG_2UINT,	__rep_set_request	},
+-    { "set_cache_max",		CFG_2UINT,	__memp_set_cache_max	},
+-    { "set_create_dir",		CFG_STRING,	__env_set_create_dir	},
+-    { "set_data_dir",		CFG_STRING,	__env_set_data_dir	},
+-    { "set_data_len",		CFG_UINT,	__env_set_data_len	},
+-    { "set_intermediate_dir_mode",CFG_STRING, __env_set_intermediate_dir_mode },
+-    { "set_lg_bsize",		CFG_UINT,	__log_set_lg_bsize	},
+-    { "set_lg_dir",		CFG_STRING,	__log_set_lg_dir	},
+-    { "set_lg_filemode",	CFG_INT,	__log_set_lg_filemode	},
+-    { "set_lg_max",		CFG_UINT,	__log_set_lg_max	},
+-    { "set_lg_regionmax",	CFG_UINT,	__log_set_lg_regionmax	},
+-    { "set_lk_max_lockers",	CFG_UINT,	__lock_set_lk_max_lockers },
+-    { "set_lk_max_locks",	CFG_UINT,	__lock_set_lk_max_locks },
+-    { "set_lk_max_objects",	CFG_UINT,	__lock_set_lk_max_objects },
+-    { "set_lk_partitions",	CFG_UINT,	__lock_set_lk_partitions },
+-    { "set_lk_tablesize",	CFG_UINT,	__lock_set_lk_tablesize },
+-    { "set_memory_max",		CFG_2UINT,	__env_set_memory_max	},
+-    { "set_metadata_dir",	CFG_STRING,	__env_set_metadata_dir	},
+-    { "set_mp_max_openfd",	CFG_INT,	__memp_set_mp_max_openfd },
+-    { "set_mp_max_write",	CFG_2INT,	__memp_set_mp_max_write },
+-    { "set_mp_mmapsize",	CFG_UINT,	__memp_set_mp_mmapsize	},
+-    { "set_mp_mtxcount",	CFG_UINT,	__memp_set_mp_mtxcount	},
+-    { "set_mp_pagesize",	CFG_UINT,	__memp_set_mp_pagesize	},
+-    { "set_shm_key",		CFG_LONG,	__env_set_shm_key	},
+-    { "set_tas_spins",		CFG_UINT,	__mutex_set_tas_spins	},
+-    { "set_thread_count",	CFG_UINT,	__env_set_thread_count },
+-    { "set_tmp_dir",		CFG_STRING,	__env_set_tmp_dir	},
+-    { "set_tx_max",		CFG_UINT,	__txn_set_tx_max	}
++    { "add_data_dir",		CFG_STRING,	(CFG_FUNC_STRING)__env_add_data_dir	},
++    { "db_data_dir",		CFG_STRING,	(CFG_FUNC_STRING)__env_set_data_dir	},
++    { "db_log_dir",		CFG_STRING,	(CFG_FUNC_STRING)__log_set_lg_dir	},
++    { "db_tmp_dir",		CFG_STRING,	(CFG_FUNC_STRING)__env_set_tmp_dir	},
++    { "mutex_set_align",	CFG_UINT,	(CFG_FUNC_UINT)__mutex_set_align	},
++    { "mutex_set_increment",	CFG_UINT,	(CFG_FUNC_UINT)__mutex_set_increment	},
++    { "mutex_set_init",		CFG_UINT,	(CFG_FUNC_UINT)__mutex_set_init	},
++    { "mutex_set_max",		CFG_UINT,	(CFG_FUNC_UINT)__mutex_set_max		},
++    { "mutex_set_tas_spins",	CFG_UINT,	(CFG_FUNC_UINT)__mutex_set_tas_spins	},
++    { "rep_set_clockskew",	CFG_2UINT,	(CFG_FUNC_2UINT)__rep_set_clockskew	},
++    { "rep_set_limit",		CFG_2UINT,	(CFG_FUNC_2UINT)__rep_set_limit		},
++    { "rep_set_nsites",		CFG_UINT,	(CFG_FUNC_UINT)__rep_set_nsites_pp	},
++    { "rep_set_priority",	CFG_UINT,	(CFG_FUNC_UINT)__rep_set_priority	},
++    { "rep_set_request",	CFG_2UINT,	(CFG_FUNC_2UINT)__rep_set_request	},
++    { "set_cache_max",		CFG_2UINT,	(CFG_FUNC_2UINT)__memp_set_cache_max	},
++    { "set_create_dir",		CFG_STRING,	(CFG_FUNC_STRING)__env_set_create_dir	},
++    { "set_data_dir",		CFG_STRING,	(CFG_FUNC_STRING)__env_set_data_dir	},
++    { "set_data_len",		CFG_UINT,	(CFG_FUNC_UINT)__env_set_data_len	},
++    { "set_intermediate_dir_mode",CFG_STRING, (CFG_FUNC_STRING)__env_set_intermediate_dir_mode },
++    { "set_lg_bsize",		CFG_UINT,	(CFG_FUNC_UINT)__log_set_lg_bsize	},
++    { "set_lg_dir",		CFG_STRING,	(CFG_FUNC_STRING)__log_set_lg_dir	},
++    { "set_lg_filemode",	CFG_INT,	(CFG_FUNC_INT)__log_set_lg_filemode	},
++    { "set_lg_max",		CFG_UINT,	(CFG_FUNC_UINT)__log_set_lg_max	},
++    { "set_lg_regionmax",	CFG_UINT,	(CFG_FUNC_UINT)__log_set_lg_regionmax	},
++    { "set_lk_max_lockers",	CFG_UINT,	(CFG_FUNC_UINT)__lock_set_lk_max_lockers },
++    { "set_lk_max_locks",	CFG_UINT,	(CFG_FUNC_UINT)__lock_set_lk_max_locks },
++    { "set_lk_max_objects",	CFG_UINT,	(CFG_FUNC_UINT)__lock_set_lk_max_objects },
++    { "set_lk_partitions",	CFG_UINT,	(CFG_FUNC_UINT)__lock_set_lk_partitions },
++    { "set_lk_tablesize",	CFG_UINT,	(CFG_FUNC_UINT)__lock_set_lk_tablesize },
++    { "set_memory_max",		CFG_2UINT,	(CFG_FUNC_2UINT)__env_set_memory_max	},
++    { "set_metadata_dir",	CFG_STRING,	(CFG_FUNC_STRING)__env_set_metadata_dir	},
++    { "set_mp_max_openfd",	CFG_INT,	(CFG_FUNC_INT)__memp_set_mp_max_openfd },
++    { "set_mp_max_write",	CFG_2INT,	(CFG_FUNC_2INT)__memp_set_mp_max_write },
++    { "set_mp_mmapsize",	CFG_UINT,	(CFG_FUNC_UINT)__memp_set_mp_mmapsize	},
++    { "set_mp_mtxcount",	CFG_UINT,	(CFG_FUNC_UINT)__memp_set_mp_mtxcount	},
++    { "set_mp_pagesize",	CFG_UINT,	(CFG_FUNC_UINT)__memp_set_mp_pagesize	},
++    { "set_shm_key",		CFG_LONG,	(CFG_FUNC_LONG)__env_set_shm_key	},
++    { "set_tas_spins",		CFG_UINT,	(CFG_FUNC_UINT)__mutex_set_tas_spins	},
++    { "set_thread_count",	CFG_UINT,	(CFG_FUNC_UINT)__env_set_thread_count },
++    { "set_tmp_dir",		CFG_STRING,	(CFG_FUNC_STRING)__env_set_tmp_dir	},
++    { "set_tx_max",		CFG_UINT,	(CFG_FUNC_UINT)__txn_set_tx_max	}
+ };
+ 
+ /*
diff --git a/pkgs/development/libraries/db/fix-gcc-15-build-6.0.patch b/pkgs/development/libraries/db/fix-gcc-15-build-6.0.patch
new file mode 100644
index 000000000000..9fd7b087b6c8
--- /dev/null
+++ b/pkgs/development/libraries/db/fix-gcc-15-build-6.0.patch
@@ -0,0 +1,95 @@
+--- a/src/env/env_config.c	2013-09-09 17:35:08.000000000 +0200
++++ b/src/env/env_config.c	2025-09-13 16:58:48.089015942 +0200
+@@ -72,49 +72,49 @@
+  *	set_tas_spins		mutex_set_tas_spins
+  */
+ static const CFG_DESC config_descs[] = {
+-    { "add_data_dir",		CFG_STRING,	__env_add_data_dir	},
+-    { "db_data_dir",		CFG_STRING,	__env_set_data_dir	},
+-    { "db_log_dir",		CFG_STRING,	__log_set_lg_dir	},
+-    { "db_tmp_dir",		CFG_STRING,	__env_set_tmp_dir	},
+-    { "mutex_set_align",	CFG_UINT,	__mutex_set_align	},
+-    { "mutex_set_increment",	CFG_UINT,	__mutex_set_increment	},
+-    { "mutex_set_init",		CFG_UINT,	__mutex_set_init	},
+-    { "mutex_set_max",		CFG_UINT,	__mutex_set_max		},
+-    { "mutex_set_tas_spins",	CFG_UINT,	__mutex_set_tas_spins	},
+-    { "rep_set_clockskew",	CFG_2UINT,	__rep_set_clockskew	},
+-    { "rep_set_limit",		CFG_2UINT,	__rep_set_limit		},
+-    { "rep_set_nsites",		CFG_UINT,	__rep_set_nsites_pp	},
+-    { "rep_set_priority",	CFG_UINT,	__rep_set_priority	},
+-    { "rep_set_request",	CFG_2UINT,	__rep_set_request	},
+-    { "set_blob_dir",		CFG_STRING,	__env_set_blob_dir	},
+-    { "set_blob_threshold",	CFG_2UINT,	__env_set_blob_threshold },
+-    { "set_cache_max",		CFG_2UINT,	__memp_set_cache_max	},
+-    { "set_create_dir",		CFG_STRING,	__env_set_create_dir	},
+-    { "set_data_dir",		CFG_STRING,	__env_set_data_dir	},
+-    { "set_data_len",		CFG_UINT,	__env_set_data_len	},
+-    { "set_intermediate_dir_mode",CFG_STRING, __env_set_intermediate_dir_mode },
+-    { "set_lg_bsize",		CFG_UINT,	__log_set_lg_bsize	},
+-    { "set_lg_dir",		CFG_STRING,	__log_set_lg_dir	},
+-    { "set_lg_filemode",	CFG_INT,	__log_set_lg_filemode	},
+-    { "set_lg_max",		CFG_UINT,	__log_set_lg_max	},
+-    { "set_lg_regionmax",	CFG_UINT,	__log_set_lg_regionmax	},
+-    { "set_lk_max_lockers",	CFG_UINT,	__lock_set_lk_max_lockers },
+-    { "set_lk_max_locks",	CFG_UINT,	__lock_set_lk_max_locks },
+-    { "set_lk_max_objects",	CFG_UINT,	__lock_set_lk_max_objects },
+-    { "set_lk_partitions",	CFG_UINT,	__lock_set_lk_partitions },
+-    { "set_lk_tablesize",	CFG_UINT,	__lock_set_lk_tablesize },
+-    { "set_memory_max",		CFG_2UINT,	__env_set_memory_max	},
+-    { "set_metadata_dir",	CFG_STRING,	__env_set_metadata_dir	},
+-    { "set_mp_max_openfd",	CFG_INT,	__memp_set_mp_max_openfd },
+-    { "set_mp_max_write",	CFG_2INT,	__memp_set_mp_max_write },
+-    { "set_mp_mmapsize",	CFG_UINT,	__memp_set_mp_mmapsize	},
+-    { "set_mp_mtxcount",	CFG_UINT,	__memp_set_mp_mtxcount	},
+-    { "set_mp_pagesize",	CFG_UINT,	__memp_set_mp_pagesize	},
+-    { "set_shm_key",		CFG_LONG,	__env_set_shm_key	},
+-    { "set_tas_spins",		CFG_UINT,	__mutex_set_tas_spins	},
+-    { "set_thread_count",	CFG_UINT,	__env_set_thread_count },
+-    { "set_tmp_dir",		CFG_STRING,	__env_set_tmp_dir	},
+-    { "set_tx_max",		CFG_UINT,	__txn_set_tx_max	}
++    { "add_data_dir",		CFG_STRING,	(int (*)())__env_add_data_dir	},
++    { "db_data_dir",		CFG_STRING,	(int (*)())__env_set_data_dir	},
++    { "db_log_dir",		CFG_STRING,	(int (*)())__log_set_lg_dir	},
++    { "db_tmp_dir",		CFG_STRING,	(int (*)())__env_set_tmp_dir	},
++    { "mutex_set_align",	CFG_UINT,	(int (*)())__mutex_set_align	},
++    { "mutex_set_increment",	CFG_UINT,	(int (*)())__mutex_set_increment	},
++    { "mutex_set_init",		CFG_UINT,	(int (*)())__mutex_set_init	},
++    { "mutex_set_max",		CFG_UINT,	(int (*)())__mutex_set_max		},
++    { "mutex_set_tas_spins",	CFG_UINT,	(int (*)())__mutex_set_tas_spins	},
++    { "rep_set_clockskew",	CFG_2UINT,	(int (*)())__rep_set_clockskew	},
++    { "rep_set_limit",		CFG_2UINT,	(int (*)())__rep_set_limit		},
++    { "rep_set_nsites",		CFG_UINT,	(int (*)())__rep_set_nsites_pp	},
++    { "rep_set_priority",	CFG_UINT,	(int (*)())__rep_set_priority	},
++    { "rep_set_request",	CFG_2UINT,	(int (*)())__rep_set_request	},
++    { "set_blob_dir",		CFG_STRING,	(int (*)())__env_set_blob_dir	},
++    { "set_blob_threshold",	CFG_2UINT,	(int (*)())__env_set_blob_threshold },
++    { "set_cache_max",		CFG_2UINT,	(int (*)())__memp_set_cache_max	},
++    { "set_create_dir",		CFG_STRING,	(int (*)())__env_set_create_dir	},
++    { "set_data_dir",		CFG_STRING,	(int (*)())__env_set_data_dir	},
++    { "set_data_len",		CFG_UINT,	(int (*)())__env_set_data_len	},
++    { "set_intermediate_dir_mode",CFG_STRING, (int (*)())__env_set_intermediate_dir_mode },
++    { "set_lg_bsize",		CFG_UINT,	(int (*)())__log_set_lg_bsize	},
++    { "set_lg_dir",		CFG_STRING,	(int (*)())__log_set_lg_dir	},
++    { "set_lg_filemode",	CFG_INT,	(int (*)())__log_set_lg_filemode	},
++    { "set_lg_max",		CFG_UINT,	(int (*)())__log_set_lg_max	},
++    { "set_lg_regionmax",	CFG_UINT,	(int (*)())__log_set_lg_regionmax	},
++    { "set_lk_max_lockers",	CFG_UINT,	(int (*)())__lock_set_lk_max_lockers },
++    { "set_lk_max_locks",	CFG_UINT,	(int (*)())__lock_set_lk_max_locks },
++    { "set_lk_max_objects",	CFG_UINT,	(int (*)())__lock_set_lk_max_objects },
++    { "set_lk_partitions",	CFG_UINT,	(int (*)())__lock_set_lk_partitions },
++    { "set_lk_tablesize",	CFG_UINT,	(int (*)())__lock_set_lk_tablesize },
++    { "set_memory_max",		CFG_2UINT,	(int (*)())__env_set_memory_max	},
++    { "set_metadata_dir",	CFG_STRING,	(int (*)())__env_set_metadata_dir	},
++    { "set_mp_max_openfd",	CFG_INT,	(int (*)())__memp_set_mp_max_openfd },
++    { "set_mp_max_write",	CFG_2INT,	(int (*)())__memp_set_mp_max_write },
++    { "set_mp_mmapsize",	CFG_UINT,	(int (*)())__memp_set_mp_mmapsize	},
++    { "set_mp_mtxcount",	CFG_UINT,	(int (*)())__memp_set_mp_mtxcount	},
++    { "set_mp_pagesize",	CFG_UINT,	(int (*)())__memp_set_mp_pagesize	},
++    { "set_shm_key",		CFG_LONG,	(int (*)())__env_set_shm_key	},
++    { "set_tas_spins",		CFG_UINT,	(int (*)())__mutex_set_tas_spins	},
++    { "set_thread_count",	CFG_UINT,	(int (*)())__env_set_thread_count },
++    { "set_tmp_dir",		CFG_STRING,	(int (*)())__env_set_tmp_dir	},
++    { "set_tx_max",		CFG_UINT,	(int (*)())__txn_set_tx_max	}
+ };
+ 
+ /*
diff --git a/pkgs/development/libraries/db/fix-gcc-15-build-6.2.patch b/pkgs/development/libraries/db/fix-gcc-15-build-6.2.patch
new file mode 100644
index 000000000000..6a89e8b0eb32
--- /dev/null
+++ b/pkgs/development/libraries/db/fix-gcc-15-build-6.2.patch
@@ -0,0 +1,105 @@
+--- a/src/env/env_config.c	2013-09-09 17:35:08.000000000 +0200
++++ b/src/env/env_config.c	2025-09-13 16:58:48.089015942 +0200
+@@ -74,54 +74,54 @@
+  *	set_tas_spins		mutex_set_tas_spins
+  */
+ static const CFG_DESC config_descs[] = {
+-    { "add_data_dir",		CFG_DIR,	__env_add_data_dir	},
+-    { "db_data_dir",		CFG_DIR,	__env_set_data_dir	},
+-    { "db_log_dir",		CFG_DIR,	__log_set_lg_dir	},
+-    { "db_tmp_dir",		CFG_DIR,	__env_set_tmp_dir	},
+-    { "home",			CFG_DIR,	__env_set_home_dir	},
+-    { "mutex_set_align",	CFG_UINT,	__mutex_set_align	},
+-    { "mutex_set_increment",	CFG_UINT,	__mutex_set_increment	},
+-    { "mutex_set_init",		CFG_UINT,	__mutex_set_init	},
+-    { "mutex_set_max",		CFG_UINT,	__mutex_set_max		},
+-    { "mutex_set_tas_spins",	CFG_UINT,	__mutex_set_tas_spins	},
+-    { "rep_set_clockskew",	CFG_2UINT,	__rep_set_clockskew	},
+-    { "rep_set_limit",		CFG_2UINT,	__rep_set_limit		},
+-    { "rep_set_nsites",		CFG_UINT,	__rep_set_nsites_pp	},
+-    { "rep_set_priority",	CFG_UINT,	__rep_set_priority_pp	},
+-    { "rep_set_request",	CFG_2UINT,	__rep_set_request	},
+-    { "set_blob_dir",		CFG_DIR,	__env_set_blob_dir	},
+-    { "set_blob_threshold",	CFG_2UINT,	__env_set_blob_threshold },
+-    { "set_cache_max",		CFG_2UINT,	__memp_set_cache_max	},
+-    { "set_create_dir",		CFG_DIR,	__env_set_create_dir	},
+-    { "set_data_dir",		CFG_DIR,	__env_set_data_dir	},
+-    { "set_data_len",		CFG_UINT,	__env_set_data_len	},
+-    { "set_ext_file_dir",	CFG_DIR,	__env_set_blob_dir	},
+-    { "set_ext_file_threshold",	CFG_2UINT,	__env_set_blob_threshold },
+-    { "set_intermediate_dir_mode",CFG_STRING, __env_set_intermediate_dir_mode },
+-    { "set_lg_bsize",		CFG_UINT,	__log_set_lg_bsize	},
+-    { "set_lg_dir",		CFG_DIR,	__log_set_lg_dir	},
+-    { "set_lg_filemode",	CFG_INT,	__log_set_lg_filemode	},
+-    { "set_lg_max",		CFG_UINT,	__log_set_lg_max	},
+-    { "set_lg_regionmax",	CFG_UINT,	__log_set_lg_regionmax	},
+-    { "set_lk_max_lockers",	CFG_UINT,	__lock_set_lk_max_lockers },
+-    { "set_lk_max_locks",	CFG_UINT,	__lock_set_lk_max_locks },
+-    { "set_lk_max_objects",	CFG_UINT,	__lock_set_lk_max_objects },
+-    { "set_lk_partitions",	CFG_UINT,	__lock_set_lk_partitions },
+-    { "set_lk_tablesize",	CFG_UINT,	__lock_set_lk_tablesize },
+-    { "set_memory_max",		CFG_2UINT,	__env_set_memory_max	},
+-    { "set_metadata_dir",	CFG_DIR,	__env_set_metadata_dir	},
+-    { "set_mp_max_openfd",	CFG_INT,	__memp_set_mp_max_openfd },
+-    { "set_mp_max_write",	CFG_2INT,	__memp_set_mp_max_write },
+-    { "set_mp_mmapsize",	CFG_UINT,	__memp_set_mp_mmapsize	},
+-    { "set_mp_mtxcount",	CFG_UINT,	__memp_set_mp_mtxcount	},
+-    { "set_mp_pagesize",	CFG_UINT,	__memp_set_mp_pagesize	},
+-    { "set_region_dir",		CFG_DIR,	__memp_set_reg_dir	},
+-    { "set_shm_key",		CFG_LONG,	__env_set_shm_key	},
+-    { "set_slice_count",	CFG_LONG,	__env_set_slice_count	},
+-    { "set_tas_spins",		CFG_UINT,	__mutex_set_tas_spins	},
+-    { "set_thread_count",	CFG_UINT,	__env_set_thread_count },
+-    { "set_tmp_dir",		CFG_DIR,	__env_set_tmp_dir	},
+-    { "set_tx_max",		CFG_UINT,	__txn_set_tx_max	}
++    { "add_data_dir",		CFG_DIR,	(int (*)())__env_add_data_dir	},
++    { "db_data_dir",		CFG_DIR,	(int (*)())__env_set_data_dir	},
++    { "db_log_dir",		CFG_DIR,	(int (*)())__log_set_lg_dir	},
++    { "db_tmp_dir",		CFG_DIR,	(int (*)())__env_set_tmp_dir	},
++    { "home",			CFG_DIR,	(int (*)())__env_set_home_dir	},
++    { "mutex_set_align",	CFG_UINT,	(int (*)())__mutex_set_align	},
++    { "mutex_set_increment",	CFG_UINT,	(int (*)())__mutex_set_increment	},
++    { "mutex_set_init",		CFG_UINT,	(int (*)())__mutex_set_init	},
++    { "mutex_set_max",		CFG_UINT,	(int (*)())__mutex_set_max		},
++    { "mutex_set_tas_spins",	CFG_UINT,	(int (*)())__mutex_set_tas_spins	},
++    { "rep_set_clockskew",	CFG_2UINT,	(int (*)())__rep_set_clockskew	},
++    { "rep_set_limit",		CFG_2UINT,	(int (*)())__rep_set_limit		},
++    { "rep_set_nsites",		CFG_UINT,	(int (*)())__rep_set_nsites_pp	},
++    { "rep_set_priority",	CFG_UINT,	(int (*)())__rep_set_priority_pp	},
++    { "rep_set_request",	CFG_2UINT,	(int (*)())__rep_set_request	},
++    { "set_blob_dir",		CFG_DIR,	(int (*)())__env_set_blob_dir	},
++    { "set_blob_threshold",	CFG_2UINT,	(int (*)())__env_set_blob_threshold },
++    { "set_cache_max",		CFG_2UINT,	(int (*)())__memp_set_cache_max	},
++    { "set_create_dir",		CFG_DIR,	(int (*)())__env_set_create_dir	},
++    { "set_data_dir",		CFG_DIR,	(int (*)())__env_set_data_dir	},
++    { "set_data_len",		CFG_UINT,	(int (*)())__env_set_data_len	},
++    { "set_ext_file_dir",	CFG_DIR,	(int (*)())__env_set_blob_dir	},
++    { "set_ext_file_threshold",	CFG_2UINT,	(int (*)())__env_set_blob_threshold },
++    { "set_intermediate_dir_mode",CFG_STRING, (int (*)())__env_set_intermediate_dir_mode },
++    { "set_lg_bsize",		CFG_UINT,	(int (*)())__log_set_lg_bsize	},
++    { "set_lg_dir",		CFG_DIR,	(int (*)())__log_set_lg_dir	},
++    { "set_lg_filemode",	CFG_INT,	(int (*)())__log_set_lg_filemode	},
++    { "set_lg_max",		CFG_UINT,	(int (*)())__log_set_lg_max	},
++    { "set_lg_regionmax",	CFG_UINT,	(int (*)())__log_set_lg_regionmax	},
++    { "set_lk_max_lockers",	CFG_UINT,	(int (*)())__lock_set_lk_max_lockers },
++    { "set_lk_max_locks",	CFG_UINT,	(int (*)())__lock_set_lk_max_locks },
++    { "set_lk_max_objects",	CFG_UINT,	(int (*)())__lock_set_lk_max_objects },
++    { "set_lk_partitions",	CFG_UINT,	(int (*)())__lock_set_lk_partitions },
++    { "set_lk_tablesize",	CFG_UINT,	(int (*)())__lock_set_lk_tablesize },
++    { "set_memory_max",		CFG_2UINT,	(int (*)())__env_set_memory_max	},
++    { "set_metadata_dir",	CFG_DIR,	(int (*)())__env_set_metadata_dir	},
++    { "set_mp_max_openfd",	CFG_INT,	(int (*)())__memp_set_mp_max_openfd },
++    { "set_mp_max_write",	CFG_2INT,	(int (*)())__memp_set_mp_max_write },
++    { "set_mp_mmapsize",	CFG_UINT,	(int (*)())__memp_set_mp_mmapsize	},
++    { "set_mp_mtxcount",	CFG_UINT,	(int (*)())__memp_set_mp_mtxcount	},
++    { "set_mp_pagesize",	CFG_UINT,	(int (*)())__memp_set_mp_pagesize	},
++    { "set_region_dir",		CFG_DIR,	(int (*)())__memp_set_reg_dir	},
++    { "set_shm_key",		CFG_LONG,	(int (*)())__env_set_shm_key	},
++    { "set_slice_count",	CFG_LONG,	(int (*)())__env_set_slice_count	},
++    { "set_tas_spins",		CFG_UINT,	(int (*)())__mutex_set_tas_spins	},
++    { "set_thread_count",	CFG_UINT,	(int (*)())__env_set_thread_count },
++    { "set_tmp_dir",		CFG_DIR,	(int (*)())__env_set_tmp_dir	},
++    { "set_tx_max",		CFG_UINT,	(int (*)())__txn_set_tx_max	}
+ };
+ 
+ /*
