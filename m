From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gopls: build failure on darwin systems during versionCheckPhase
Date: Wed, 24 Dec 2025 21:47:28 +0000
Message-ID: <473777.c3690536270@nixpkgs.nixlore.dev>
In-Reply-To: <473777@nixpkgs.nixlore.dev>
References: <473777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473777#issuecomment-3690536270
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> looks like gopls starts its cache before returning the version and that fails for darwin for whatever reason. I have no experience with darwin, the only hint I can offer is that GOPLSCACHE sets the directory so maybe setting it to some other value during versionCheckHook will help

I took a second look at this, and tried to build an overlay with your suggestion:

```
{
  config,
  pkgs,
  lib,
  ...
}:
{
  nixpkgs.overlays = [
    (final: prev: {
      gopls = prev.gopls.overrideAttrs (old: {
        env = {
          GOPLSCACHE = "/tmp/debug/goppls/"; # created manually
        };
      });
    })
  ];
}

```

Didn't seem to help or fix issue, or perhaps I just misunderstood or implemented it wrong.

Did take another look at the error:

> ... can't create cache: mkdir /tmp/gopls/90656082: permission denied

Inspected perms on directory:

```
# sudo ls -hal /tmp
...
drwx------  3 _nixbld12 wheel   96 Dec 23 23:06 gopls
...

# sudo ls -hal /tmp/gopls
total 0
drwx------  3 _nixbld12 wheel   96 Dec 23 23:06 .
drwxrwxrwt 38 root      wheel 1.2K Dec 24 15:30 ..
drwx------  2 _nixbld12 wheel   64 Dec 23 23:06 90656082
```

Nothing really stood out here, so just decided to move/rename the `/tmp/gopls` directory with `sudo mv /tmp/gopls /tmp/gopls1` and re-build.

Now the `versionCheckPhase` error is gone:

```
# nix log /nix/store/gpjzxs9pbf20irhw9wcvjhrzh333vxy4-gopls-0.21.0.drv
...
Executing versionCheckPhase
Successfully managed to find version 0.21.0 in the output of the command /nix/store/cqd8b7w0krdhvp8l8pxn75syg1cdlgif-gopls-0.21.0/bin/gopls version
golang.org/x/tools/gopls v0.21.0
Finished versionCheckPhase
no Makefile or custom installCheckPhase, doing nothing
```

But run into:

```
┏━ 8 Errors:
 ⋮
┃ error: Cannot build '/nix/store/1r3f3zn01z7hdiibzc5rasmi0xfg1d2r-home-manager-applications.drv'.
┃        Reason: 1 dependency failed.                                                                                               ┃        Output paths:
┃          /nix/store/x5s3vkbh9z97wn7ab2vla2zyfcciqr1m-home-manager-applications
┃ error: output '/nix/store/cqd8b7w0krdhvp8l8pxn75syg1cdlgif-gopls-0.21.0' is not allowed to refer to the following paths:
┃          /nix/store/52f5kjcmgmvgrz3rij676b3rjmgg5l5g-go-1.25.4
```
