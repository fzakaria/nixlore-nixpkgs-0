From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `pythonImportsCheck` has false positives in the presence of unsatisfied direct dependencies
Date: Fri, 31 Oct 2025 20:20:26 +0000
Message-ID: <457347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457347
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's take `python3Packages.google-cloud-bigquery` as an example: it builds (`/nix/store/8p3yxl9ka1rgl6sf0rc5a3l1bfylm779-python3.13-google-cloud-bigquery-3.35.1` as of 588eb401), and passes its `pythonImportsCheck`, but trying to import it results in a missing dependency error:
```
winter@winter-desktop ~/s/nixpkgs (empty)> nix-shell -I nixpkgs=. -p "python3.withPackages (p: [p.google-cloud-bigquery])" --run "python3 -c 'import google.cloud.bigquery'"
Traceback (most recent call last):
  File "<string>", line 1, in <module>
    import google.cloud.bigquery
  File "/nix/store/d1f5837kwm3bs5vxfay3yvgnrv2dzyaa-python3-3.13.8-env/lib/python3.13/site-packages/google/cloud/bigquery/__init__.py", line 36, in <module>
    from google.cloud.bigquery.client import Client
  File "/nix/store/d1f5837kwm3bs5vxfay3yvgnrv2dzyaa-python3-3.13.8-env/lib/python3.13/site-packages/google/cloud/bigquery/client.py", line 72, in <module>
    from google.cloud.bigquery import _job_helpers
  File "/nix/store/d1f5837kwm3bs5vxfay3yvgnrv2dzyaa-python3-3.13.8-env/lib/python3.13/site-packages/google/cloud/bigquery/_job_helpers.py", line 48, in <module>
    from google.cloud.bigquery import job
  File "/nix/store/d1f5837kwm3bs5vxfay3yvgnrv2dzyaa-python3-3.13.8-env/lib/python3.13/site-packages/google/cloud/bigquery/job/__init__.py", line 27, in <module>
    from google.cloud.bigquery.job.copy_ import CopyJob
  File "/nix/store/d1f5837kwm3bs5vxfay3yvgnrv2dzyaa-python3-3.13.8-env/lib/python3.13/site-packages/google/cloud/bigquery/job/copy_.py", line 22, in <module>
    from google.cloud.bigquery.table import TableReference
  File "/nix/store/d1f5837kwm3bs5vxfay3yvgnrv2dzyaa-python3-3.13.8-env/lib/python3.13/site-packages/google/cloud/bigquery/table.py", line 63, in <module>
    from google.cloud.bigquery import _pandas_helpers
  File "/nix/store/d1f5837kwm3bs5vxfay3yvgnrv2dzyaa-python3-3.13.8-env/lib/python3.13/site-packages/google/cloud/bigquery/_pandas_helpers.py", line 34, in <module>
    from google.cloud.bigquery import _versions_helpers
  File "/nix/store/d1f5837kwm3bs5vxfay3yvgnrv2dzyaa-python3-3.13.8-env/lib/python3.13/site-packages/google/cloud/bigquery/_versions_helpers.py", line 20, in <module>
    import packaging.version
ModuleNotFoundError: No module named 'packaging'
```
This is because somehow, `packaging` makes it into the `PYTHONPATH` of the build environment (not from check inputs nor `setuptools`, no idea what yet), which then results in the import checks succeeding.

A fix from this would be to try and construct a "pure" `PYTHONPATH` to run the test in, but I struggled with getting something like this very bad PoC to work:
```diff
diff --git a/pkgs/development/interpreters/python/hooks/python-imports-check-hook.sh b/pkgs/development/interpreters/python/hooks/python-imports-check-hook.sh
index c3c758d6a9..0bb4409e65 100644
--- a/pkgs/development/interpreters/python/hooks/python-imports-check-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/python-imports-check-hook.sh
@@ -14,11 +14,10 @@
             echo "Using python specific output \$python for imports check"
             pythonImportsCheckOutput=$python
         fi
-        export PYTHONPATH="$pythonImportsCheckOutput/@pythonSitePackages@:$PYTHONPATH"
         # Python modules and namespaces names are Python identifiers, which must not contain spaces.
         # See https://docs.python.org/3/reference/lexical_analysis.html
         # shellcheck disable=SC2048,SC2086
-        (cd "$pythonImportsCheckOutput" && @pythonCheckInterpreter@ -c 'import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))' ${pythonImportsCheck[*]})
+        (export PYTHONPATH="$pythonImportsCheckOutput/@pythonSitePackages@:$cleanPythonPath" && cd "$pythonImportsCheckOutput" && @pythonCheckInterpreter@ -c 'import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))' ${pythonImportsCheck[*]})
     fi
 }

diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index 04deb32b6a..5af8bf3b72 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -396,6 +396,14 @@

       inherit dontWrapPythonPrograms;

+      preInstall = lib.optionalString (stdenv.buildPlatform == stdenv.hostPlatform) ''
+        export cleanPythonPath=${lib.escapeShellArg (lib.concatMapStringsSep ":" (p: "${p}/${python.sitePackages}") (python.pkgs.requiredPythonModules [{
+          requiredPythonModules = getFinalPassthru "requiredPythonModules";
+          pythonModule = getFinalPassthru "pythonModule";
+          outPath = "";
+        }]))}
+      '';
+
       postFixup =
         optionalString (!finalAttrs.dontWrapPythonPrograms) ''
           wrapPythonPrograms
```
(don't ask, it's Cursed)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/457347
