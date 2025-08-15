From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jspecify: init at 1.0.0
Date: Fri, 15 Aug 2025 07:12:00 +0000
Message-ID: <433781.c3190816359@nixpkgs.nixlore.dev>
In-Reply-To: <433781@nixpkgs.nixlore.dev>
References: <433781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433781#issuecomment-3190816359
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yzhou216 `nix-shell -p nix-update --run "nix-update jspecify"` fails with:
```
Traceback (most recent call last):
  File "/nix/store/n1vv7xlb7vxz4bj6j5fwyiqpnk9dbhf1-nix-update-1.12.1/bin/.nix-update-wrapped", line 9, in <module>
    sys.exit(main())
             ~~~~^^
  File "/nix/store/n1vv7xlb7vxz4bj6j5fwyiqpnk9dbhf1-nix-update-1.12.1/lib/python3.13/site-packages/nix_update/__init__.py", line 405, in main
    package = update(options)
  File "/nix/store/n1vv7xlb7vxz4bj6j5fwyiqpnk9dbhf1-nix-update-1.12.1/lib/python3.13/site-packages/nix_update/update.py", line 510, in update
    update_hash = update_version(
        opts,
    ...<3 lines>...
        opts.version_regex,
    )
  File "/nix/store/n1vv7xlb7vxz4bj6j5fwyiqpnk9dbhf1-nix-update-1.12.1/lib/python3.13/site-packages/nix_update/update.py", line 350, in update_version
    raise UpdateError(msg)
nix_update.errors.UpdateError: Could not find a url in the derivations src attribute
```
It looks like by default `nix-update-script { }` is not compatible with `fetchMavenArtifact`. It looks like this can be fixed with some scripts, but realistically `jspecify` is unlikely to change for a while and if it does updating manually isn't hard.

I'm going to remove the `nix-update-script` script stuff for now in order to keep things simple.
