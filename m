From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] python3Packages.datalad: set DATALAD_TESTS_NONETWORK to disable network tests
Date: Thu, 15 Jan 2026 20:57:23 +0000
Message-ID: <480476.patch.536d238d525f@nixpkgs.nixlore.dev>
In-Reply-To: <480476@nixpkgs.nixlore.dev>
References: <480476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480476/commits/536d238d525f0a15af0f7868ac6ceda08d67a905
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/datalad/default.nix        | 28 ++++---------------
 1 file changed, 5 insertions(+), 23 deletions(-)

diff --git a/pkgs/development/python-modules/datalad/default.nix b/pkgs/development/python-modules/datalad/default.nix
index c6fdcc61b5f8..df51a5e581fb 100644
--- a/pkgs/development/python-modules/datalad/default.nix
+++ b/pkgs/development/python-modules/datalad/default.nix
@@ -126,6 +126,7 @@ buildPythonPackage rec {
 
   preCheck = ''
     export HOME=$TMPDIR
+    export DATALAD_TESTS_NONETWORK=1
   '';
 
   # tests depend on apps in $PATH which only will get installed after the test
@@ -143,8 +144,11 @@ buildPythonPackage rec {
     "test_status_custom_summary_no_repeats"
     "test_quoting"
 
-    #  No such file or directory: 'git-annex-remote-[...]"
+    # Tries to run `git` and fails
+    "test_reckless"
     "test_create"
+
+    #  No such file or directory: 'git-annex-remote-[...]"
     "test_ensure_datalad_remote_maybe_enable"
 
     # "git-annex: unable to use external special remote git-annex-remote-datalad"
@@ -191,28 +195,6 @@ buildPythonPackage rec {
     "test_download_url_need_datalad_remote"
     "test_datalad_credential_helper - assert False"
 
-    # need internet access
-    "test_clone_crcns"
-    "test_clone_datasets_root"
-    "test_reckless"
-    "test_autoenabled_remote_msg"
-    "test_ria_http_storedataladorg"
-    "test_gin_cloning"
-    "test_nonuniform_adjusted_subdataset"
-    "test_install_datasets_root"
-    "test_install_simple_local"
-    "test_install_dataset_from_just_source"
-    "test_install_dataset_from_just_source_via_path"
-    "test_datasets_datalad_org"
-    "test_get_cached_dataset"
-    "test_cached_dataset"
-    "test_cached_url"
-    "test_anonymous_s3"
-    "test_protocols"
-    "test_get_versioned_url_anon"
-    "test_install_recursive_github"
-    "test_failed_install_multiple"
-
     # pbcopy not found
     "test_wtf"
 
