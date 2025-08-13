From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.webdriver-manager: not available on Darwin
Date: Wed, 13 Aug 2025 06:52:14 +0000
Message-ID: <430566.c3182408282@nixpkgs.nixlore.dev>
In-Reply-To: <430566@nixpkgs.nixlore.dev>
References: <430566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430566#issuecomment-3182408282
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests failed due to `mdfind: command not found`, triggered by the following function:

```python
# /nix/store/8d8nmmjrhgxmsfn20lp7d8mp6l61bs55-python3.13-pybrowsers-1.3.0/lib/python3.13/site-packages/browsers/__init__.py

    def browsers() -> Iterator[Browser]:  # type: ignore[return]
        if sys.platform == "darwin":
            found_browser_plists = set()
    
            for browser, bundle_id, version_string in OSX_BROWSER_BUNDLE_LIST:
                app_dirs = subprocess.getoutput(f'mdfind "kMDItemCFBundleIdentifier == {bundle_id}"').splitlines()
...
```

I think this is one of the core functions in the package, so disabling the tests might not make much sense.
