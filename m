From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-tui: init at 0.6.0
Date: Sat, 16 Aug 2025 22:56:38 +0000
Message-ID: <434081.rc2280636751@nixpkgs.nixlore.dev>
In-Reply-To: <434081.rc2280618628@nixpkgs.nixlore.dev>
References: <434081@nixpkgs.nixlore.dev> <434081.rc2280618628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434081#discussion_r2280636751
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radicle-tui/package.nix b/pkgs/by-name/ra/radicle-tui/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +
> +  propagatedUserEnvPkgs = [ radicle-node ];
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/rad-tui \
> +      --suffix PATH : ${lib.makeBinPath finalAttrs.propagatedUserEnvPkgs}
> +  '';
> +

I think this just need to be manually updated:
```
fetching path input 'path:/nix/store/q99pyghmcw1zkf1p0w76lj8ik7kqx16m-source'

Going to be running update for following packages:
 - radicle-tui-0.6.0

Press Enter key to continue...

Running update for:
Enqueuing group of 1 packages
 - radicle-tui-0.6.0: UPDATING ...
 - radicle-tui-0.6.0: ERROR

--- SHOWING ERROR LOG FOR radicle-tui-0.6.0 ----------------------

Traceback (most recent call last):
  File "/nix/store/k0hz0zsf548cf7qf0kzqy0r332lg6nr8-nix-update-1.12.1/bin/.nix-update-wrapped", line 9, in <module>
    sys.exit(main())
             ~~~~^^
  File "/nix/store/k0hz0zsf548cf7qf0kzqy0r332lg6nr8-nix-update-1.12.1/lib/python3.13/site-packages/nix_update/__init__.py", line 405, in main
    package = update(options)
  File "/nix/store/k0hz0zsf548cf7qf0kzqy0r332lg6nr8-nix-update-1.12.1/lib/python3.13/site-packages/nix_update/update.py", line 510, in update
    update_hash = update_version(
        opts,
    ...<3 lines>...
        opts.version_regex,
    )
  File "/nix/store/k0hz0zsf548cf7qf0kzqy0r332lg6nr8-nix-update-1.12.1/lib/python3.13/site-packages/nix_update/update.py", line 365, in update_version
    new_version = fetch_latest_version(
        package.parsed_url,
    ...<5 lines>...
        fetcher_args={"use_github_releases": opts.use_github_releases},
    )
  File "/nix/store/k0hz0zsf548cf7qf0kzqy0r332lg6nr8-nix-update-1.12.1/lib/python3.13/site-packages/nix_update/version/__init__.py", line 172, in fetch_latest_version
    raise VersionError(msg)
nix_update.errors.VersionError: Please specify the version. We can only get the latest version from codeberg/crates.io/gitea/github/gitlab/pypi/savannah/sourcehut/rubygems/npm projects right now


--- SHOWING ERROR LOG FOR radicle-tui-0.6.0 ----------------------
The update script for radicle-tui-0.6.0 failed with exit code 1
```
