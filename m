From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: RFC: change `Machine.systemctl` to use `Machine.succeed`
Date: Wed, 07 Oct 2026 14:28:20 +0000
Message-ID: <440661.c6040109219@nixpkgs.nixlore.dev>
In-Reply-To: <440661@nixpkgs.nixlore.dev>
References: <440661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440661#issuecomment-6040109219
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> wondering if there's legit reasons to have this command failing.

There are. For example:

```console
$ man systemctl
     is-active PATTERN...
         Check whether any of the specified  units  are  active
         (i.e. running). Returns an exit code 0 if at least one
         is  active,  or  non-zero otherwise. Unless --quiet is
         specified, this will also print the current unit state
         to standard output.
```

Looks like there are other `is-*` subcommands as well.
