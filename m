From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.webdriver-manager: not available on Darwin
Date: Wed, 13 Aug 2025 08:02:43 +0000
Message-ID: <430566.c3182652226@nixpkgs.nixlore.dev>
In-Reply-To: <430566@nixpkgs.nixlore.dev>
References: <430566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430566#issuecomment-3182652226
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might be a bug in `pybrowsers`. I have the following:

```diff
diff --git i/pkgs/development/python-modules/pybrowsers/default.nix w/pkgs/development/python-modules/pybrowsers/default.nix
index 4f1abf26d40e..5d271d9a18b7 100644
--- i/pkgs/development/python-modules/pybrowsers/default.nix
+++ w/pkgs/development/python-modules/pybrowsers/default.nix
@@ -17,6 +17,16 @@ buildPythonPackage rec {
     hash = "sha256-GW5yuBc9lwGIUK/ZH4qHFXlA+wyMD6HdShq0A/ydb+k=";
   };

+  patchPhase = ''
+    runHook prePatch
+
+    substituteInPlace browsers/osx.py \
+      --replace-fail 'mdfind' '/usr/bin/mdfind'
+
+    runHook postPatch
+  '';
+
+
   build-system = [ poetry-core ];

   # Tests want to interact with actual browsers
```

and got:

```
...
tests/conftest.py:13:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
/nix/store/kxh3pz22sjzi9k93kiv7n884w8f71glf-python3.13-pybrowsers-1.3.0/lib/python3.13/site-packages/browsers/__init__.py:27: in browsers
    yield from osx.browsers()
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

    def browsers() -> Iterator[Browser]:  # type: ignore[return]
        if sys.platform == "darwin":
            found_browser_plists = set()

            for browser, bundle_id, version_string in OSX_BROWSER_BUNDLE_LIST:
                app_dirs = subprocess.getoutput(f'/usr/bin/mdfind "kMDItemCFBundleIdentifier == {bundle_id}"').splitlines()
                for app_dir in app_dirs:
                    plist_path = os.path.join(app_dir, "Contents/Info.plist")
                    if plist_path in found_browser_plists:
                        continue

                    found_browser_plists.add(plist_path)

>                   with open(plist_path, "rb") as f:
E                   FileNotFoundError: [Errno 2] No such file or directory: '/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh: line 1: /usr/bin/mdfind: Operation not permitted/Contents/Info.plist'

/nix/store/kxh3pz22sjzi9k93kiv7n884w8f71glf-python3.13-pybrowsers-1.3.0/lib/python3.13/site-packages/browsers/osx.py:66: FileNotFoundError
...
```

They probably should've added a guard on `app_dir` in https://github.com/roniemartinez/browsers/blob/1.3.0/browsers/osx.py#L59, something like `if not app_dir: continue`
