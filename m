From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.mlx{,-bin,-metal}: add Darwin wheel packaging
Date: Thu, 13 Aug 2026 00:46:07 +0000
Message-ID: <524484.rc3771489056@nixpkgs.nixlore.dev>
In-Reply-To: <524484.patch.f9273e0e9e1e@nixpkgs.nixlore.dev>
References: <524484@nixpkgs.nixlore.dev> <524484.patch.f9273e0e9e1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524484#discussion_r3771489056
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mlx-metal/default.nix b/pkgs/development/python-modules/mlx-metal/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  buildPythonPackage,
> +  fetchPypi,
> +  lib,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "mlx-metal";
> +  version = "0.31.2";

Without an update script, this will become stale. Can we add one? I tried to run the maintainers script but it currently fails:
```
nix-shell ./maintainers/scripts/update.nix --argstr package python314Packages.mlx-metal
[...]
Traceback (most recent call last):
  File "/nix/store/dxcaw63bpg4rhhvhcn4r5rflm01q49fj-nix-update-1.16.0/bin/.nix-update-wrapped", line 9, in <module>
    sys.exit(main())
             ~~~~^^
  File "/nix/store/dxcaw63bpg4rhhvhcn4r5rflm01q49fj-nix-update-1.16.0/lib/python3.13/site-packages/nix_update/__init__.py", line 482, in main
    package = update(options)
  File "/nix/store/dxcaw63bpg4rhhvhcn4r5rflm01q49fj-nix-update-1.16.0/lib/python3.13/site-packages/nix_update/update.py", line 214, in update
    update_hash = update_version(
        opts,
    ...<3 lines>...
        opts.version_regex,
    )
  File "/nix/store/dxcaw63bpg4rhhvhcn4r5rflm01q49fj-nix-update-1.16.0/lib/python3.13/site-packages/nix_update/update.py", line 118, in update_version
    new_version = fetch_new_version(opts, package, version, preference, version_regex)
  File "/nix/store/dxcaw63bpg4rhhvhcn4r5rflm01q49fj-nix-update-1.16.0/lib/python3.13/site-packages/nix_update/update.py", line 108, in fetch_new_version
    return fetch_latest_version(package.parsed_url, config)
  File "/nix/store/dxcaw63bpg4rhhvhcn4r5rflm01q49fj-nix-update-1.16.0/lib/python3.13/site-packages/nix_update/version/__init__.py", line 215, in fetch_latest_version
    raise VersionError(msg)
nix_update.errors.VersionError: Please specify the version. We can only get the latest version from codeberg/crates.io/gitea/github/gitlab/pypi/savannah/sourcehut/rubygems/npm projects right now
```
