From: "Vazgen005" <Vazgen005@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.desktop-entry-lib: 3.1 -> 5.0
Date: Fri, 11 Dec 2026 01:01:53 +0000
Message-ID: <593350.c7605991237@nixpkgs.nixlore.dev>
In-Reply-To: <593350@nixpkgs.nixlore.dev>
References: <593350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593350#issuecomment-7605991237
X-GitHub-Login: Vazgen005
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While this PR is not merged. I wrote this overlay
```nix
  modifications = final: prev: {
    # desktop-entry-lib < 4.1 (the version gearlever is pinned to in nixpkgs)
    # writes StartupWMClass as a second TryExec= key, so GLib refuses to load the
    # desktop entries Gear Lever creates for AppImages that have a StartupWMClass.
    # Becomes a no-op once nixpkgs ships 4.1 or newer; drop it when that happens.
    pythonPackagesExtensions = prev.pythonPackagesExtensions ++ [
      (python-final: python-prev: {
        desktop-entry-lib = python-prev.desktop-entry-lib.overrideAttrs (
          old:
          prev.lib.optionalAttrs (prev.lib.versionOlder python-prev.desktop-entry-lib.version "4.1") {
            postPatch = (old.postPatch or "") + ''
              substituteInPlace desktop_entry_lib/__init__.py \
                --replace-fail 'text += f"TryExec={self.StartupWMClass}\n"' \
                               'text += f"StartupWMClass={self.StartupWMClass}\n"'
            '';
          }
        );
      })
    ];
  };
  ```
