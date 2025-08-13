From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.webdriver-manager: not available on Darwin
Date: Wed, 13 Aug 2025 14:03:53 +0000
Message-ID: <430566.c3184076091@nixpkgs.nixlore.dev>
In-Reply-To: <430566@nixpkgs.nixlore.dev>
References: <430566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430566#issuecomment-3184076091
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yep, had to disable sandbox for this one

the following patch worked for me without disabling any more tests (gotta remove the unused stdenv, but im lazy to go back and generate a new one), feel free to take whatever y'all need

```diff
diff --git c/pkgs/development/python-modules/pybrowsers/default.nix i/pkgs/development/python-modules/pybrowsers/default.nix
index 4f1abf26d40e..f3ef4f60af8d 100644
--- c/pkgs/development/python-modules/pybrowsers/default.nix
+++ i/pkgs/development/python-modules/pybrowsers/default.nix
@@ -17,6 +17,8 @@ buildPythonPackage rec {
     hash = "sha256-GW5yuBc9lwGIUK/ZH4qHFXlA+wyMD6HdShq0A/ydb+k=";
   };

+  patches = [ ./skip.patch ];
+
   build-system = [ poetry-core ];

   # Tests want to interact with actual browsers
diff --git c/pkgs/development/python-modules/pybrowsers/skip.patch i/pkgs/development/python-modules/pybrowsers/skip.patch
new file mode 100644
index 000000000000..0f8032210eeb
--- /dev/null
+++ i/pkgs/development/python-modules/pybrowsers/skip.patch
@@ -0,0 +1,17 @@
+diff --git i/browsers/osx.py w/browsers/osx.py
+index 12e8ba5..f5c7692 100644
+--- i/browsers/osx.py
++++ w/browsers/osx.py
+@@ -55,8 +55,11 @@ def browsers() -> Iterator[Browser]:  # type: ignore[return]
+         found_browser_plists = set()
+
+         for browser, bundle_id, version_string in OSX_BROWSER_BUNDLE_LIST:
+-            app_dirs = subprocess.getoutput(f'mdfind "kMDItemCFBundleIdentifier == {bundle_id}"').splitlines()
++            app_dirs = subprocess.getoutput(f'/usr/bin/mdfind "kMDItemCFBundleIdentifier == {bundle_id}"').splitlines()
+             for app_dir in app_dirs:
++                if not app_dir.strip():
++                    continue
++
+                 plist_path = os.path.join(app_dir, "Contents/Info.plist")
+                 if plist_path in found_browser_plists:
+                     continue
diff --git c/pkgs/development/python-modules/webdriver-manager/default.nix i/pkgs/development/python-modules/webdriver-manager/default.nix
index beee52645bb8..06b0cd8245fb 100644
--- c/pkgs/development/python-modules/webdriver-manager/default.nix
+++ i/pkgs/development/python-modules/webdriver-manager/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   packaging,
@@ -68,6 +69,5 @@ buildPythonPackage rec {
     changelog = "https://github.com/SergeyPirogov/webdriver_manager/blob/${version}/CHANGELOG.md";
     license = licenses.asl20;
     maintainers = with maintainers; [ fab ];
-    platforms = platforms.linux;
   };
 }
```
