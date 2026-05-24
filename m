From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] netboxPlugins.netbox-lifecycle: init at 1.1.9, python3Packages.pydriller: init at 2.9, netboxPlugins.netbox-config-backup: init at 2.2.2, netboxPlugins.netbox-lists: init at 4.0.4, netboxPlugins.netbox-security: init at 1.4.5
Date: Sun, 24 May 2026 23:52:01 +0000
Message-ID: <523753.c4530568409@nixpkgs.nixlore.dev>
In-Reply-To: <523753@nixpkgs.nixlore.dev>
References: <523753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523753#issuecomment-4530568409
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > What should we do? Creating exception for these tests seams to be a lot of work, mocking all the broken functions, seams to be very tedious as well, especially when they change something in the future...
> 
> Can you exclude files or entire directories where those tests are?

Not really, got 5 passed tests left, ...
```diff
--- a/pkgs/development/python-modules/pydriller/default.nix
+++ b/pkgs/development/python-modules/pydriller/default.nix
@@ -10,6 +10,9 @@
   pytz,
   types-pytz,
   lizard,
+
+  psutil,
+  mock,
 }:
 
 buildPythonPackage rec {
@@ -26,9 +29,6 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
-  # require internet access
-  doChecks = false;
-
   dependencies = [
     gitpython
     pytz
@@ -36,6 +36,23 @@ buildPythonPackage rec {
     lizard
   ];
 
+  # require internet access
+  doChecks = false;
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    psutil
+    mock
+  ];
+
+  postPatch = ''
+    # need internet
+    rm tests/integration/test_between_dates.py tests/integration/test_between_tags.py tests/integration/test_commit_filters.py tests/integration/test_dates_and_timezones.py tests/integration/test_mailmap.py tests/metrics/process/test_change_set.py tests/metrics/process/test_code_churn.py tests/metrics/process/test_commits_count.py tests/metrics/process/test_contributors_count.py tests/metrics/process/test_contributors_experience_count.py tests/metrics/process/test_history_complexity_count.py tests/metrics/process/test_hunks_count.py tests/metrics/process/test_lines_added.py tests/metrics/process/test_lines_count.py tests/metrics/process/test_lines_removed.py tests/metrics/process/test_minor_contributors_count.py tests/test_commit.py tests/test_git.py tests/test_repository.py tests/test_mailmap.py tests/test_dmm.py tests/test_diff.py tests/integration/test_ranges.py
+  '';
+
+
+  pythonImportsCheck = [ "pydriller" ];
+
   meta = {
     description = "Python Framework to analyse Git repositories";
     homepage = "https://pydriller.readthedocs.io/en/latest/";
```
I've grepped for FAILED tests, then used some awk magic to extract all files, ran sort -u and removed these

```
python3.13-pydriller> tests/metrics/process/test_process_metric.py::test_type_error[test-repos/pydriller-None-to0-None-81ddf7e78d92f3aaa212d5924d1ae0ed1fd980e6] PASSED [ 20%]
python3.13-pydriller> tests/metrics/process/test_process_metric.py::test_type_error[test-repos/pydriller-since1-None-ab36bf45859a210b0eae14e17683f31d19eea041-None] PASSED [ 40%]
python3.13-pydriller> tests/test_developer.py::test_eq_dev PASSED                              [ 60%]
python3.13-pydriller> tests/test_developer.py::test_representation PASSED                      [ 80%]
python3.13-pydriller> tests/test_memory_consumption.py::test_memory PASSED                     [100%]
python3.13-pydriller> 
python3.13-pydriller> ============================== 5 passed in 0.09s ===============================
python3.13-pydriller> Finished executing pytestCheckPhase
python3.13-pydriller> Running phase: pytestcachePhase
python3.13-pydriller> Running phase: pytestRemoveBytecodePhase
```
