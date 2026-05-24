From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] netboxPlugins.netbox-lifecycle: init at 1.1.9, python3Packages.pydriller: init at 2.9, netboxPlugins.netbox-config-backup: init at 2.2.2, netboxPlugins.netbox-lists: init at 4.0.4, netboxPlugins.netbox-security: init at 1.4.5
Date: Sun, 24 May 2026 20:38:07 +0000
Message-ID: <523753.c4529899918@nixpkgs.nixlore.dev>
In-Reply-To: <523753@nixpkgs.nixlore.dev>
References: <523753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523753#issuecomment-4529899918
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The majority of tests for python3Packages.pydriller fail (104 failed, 45 passed, 153 errors), because the test cannot access internet (github.com). 

> fatal: unable to access 'https://github.com/ishepard/pydriller/': Could not resolve host: github.com

I've tried to fix this by replacing urls with paths to fixed-output-derivations, but this didn't work either, especially there are certain checks which would need to be bypassed as well:

> python3.13-pydriller> >           assert Repository._get_repo_name_from_url(url) == "[academicpages.github.io](https://academicpages.github.io/)"
> python3.13-pydriller> E           AssertionError: assert 'c9amx7ma3h03...y9mqiv-source' == '[academicpages.github.io](https://academicpages.github.io/)'
> python3.13-pydriller> E             
> python3.13-pydriller> E             - [academicpages.github.io](https://academicpages.github.io/)
> python3.13-pydriller> E             + c9amx7ma3h032yn9263kj0wfxyy9mqiv-source

```diff
--- a/pkgs/development/python-modules/pydriller/default.nix
+++ b/pkgs/development/python-modules/pydriller/default.nix
@@ -10,6 +10,10 @@
   pytz,
   types-pytz,
   lizard,
+
+  # test dependencies
+  psutil,
+  mock,
 }:
 
 buildPythonPackage rec {
@@ -26,9 +30,6 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
-  # require internet access
-  doChecks = false;
-
   dependencies = [
     gitpython
     pytz
@@ -36,6 +37,20 @@ buildPythonPackage rec {
     lizard
   ];
 
+  postPatch = ''
+    substituteInPlace tests/test_repository.py \
+      --replace "https://github.com/ishepard/pydriller" "$src" \
+      --replace "https://github.com/ishepard/pydriller.git" "$src" \
+      --replace "https://github.com/mauricioaniche/repodriller.git" "$src" \
+      --replace "https://github.com/academicpages/academicpages.github.io" "$src"
+  '';
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    psutil
+    mock
+  ];
+
   meta = {
     description = "Python Framework to analyse Git repositories";
     homepage = "https://pydriller.readthedocs.io/en/latest/";
```

What should we do? Creating exception for these tests seams to be a lot of work, mocking all the broken functions, seams to be very tedious as well, especially when they change something in the future...
