From: "googleson78" <googleson78@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deluge: use standard-pkg-resources
Date: Mon, 10 Aug 2026 11:58:24 +0000
Message-ID: <546761.c5239796359@nixpkgs.nixlore.dev>
In-Reply-To: <546761@nixpkgs.nixlore.dev>
References: <546761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546761#issuecomment-5239796359
X-GitHub-Login: googleson78
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to not be enough to fix the `deluge` package itself, or at least for me, when I try to launch it from the merge commit in which this was merged, I still get something along these lines:
```bash
kodo :: ~ » deluge                                                                                                                                                                         1 ↵
/nix/store/s99rxxw7i0hb9g2ixg9nfld4n6lppjqj-python3.14-deluge-gtk-2.2.0/lib/python3.14/site-packages/deluge/ui/ui_entry.py:20: UserWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html. The pkg_resources package is slated for removal as early as 2025-11-30. Refrain from using this package or pin to Setuptools<81.
  import pkg_resources
Traceback (most recent call last):
  File "/nix/store/s99rxxw7i0hb9g2ixg9nfld4n6lppjqj-python3.14-deluge-gtk-2.2.0/bin/..deluge-wrapped-wrapped", line 9, in <module>
    sys.exit(start_ui())
             ~~~~~~~~^^
  File "/nix/store/s99rxxw7i0hb9g2ixg9nfld4n6lppjqj-python3.14-deluge-gtk-2.2.0/lib/python3.14/site-packages/deluge/ui/ui_entry.py", line 40, in start_ui
    ui_entrypoints[entrypoint.name] = entrypoint.load()
                                      ~~~~~~~~~~~~~~~^^
  File "/nix/store/450z43agzws4qil347rhac7fn0ll2s0s-python3.14-standard-pkg-resources-1.0.0/lib/python3.14/site-packages/pkg_resources/__init__.py", line 2778, in load
    self.require(*args, **kwargs)  # type: ignore[arg-type]
    ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^
  File "/nix/store/450z43agzws4qil347rhac7fn0ll2s0s-python3.14-standard-pkg-resources-1.0.0/lib/python3.14/site-packages/pkg_resources/__init__.py", line 2806, in require
    items = working_set.resolve(reqs, env, installer, extras=self.extras)
  File "/nix/store/450z43agzws4qil347rhac7fn0ll2s0s-python3.14-standard-pkg-resources-1.0.0/lib/python3.14/site-packages/pkg_resources/__init__.py", line 894, in resolve
    dist = self._resolve_dist(
        req, best, replace_conflicting, env, installer, required_by, to_activate
    )
  File "/nix/store/450z43agzws4qil347rhac7fn0ll2s0s-python3.14-standard-pkg-resources-1.0.0/lib/python3.14/site-packages/pkg_resources/__init__.py", line 935, in _resolve_dist
    raise DistributionNotFound(req, requirers)
pkg_resources.DistributionNotFound: The 'setuptools' distribution was not found and is required by the application
```
