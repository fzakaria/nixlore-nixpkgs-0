From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Wed, 11 Mar 2026 17:27:59 +0000
Message-ID: <478109.c4040867617@nixpkgs.nixlore.dev>
In-Reply-To: <478109@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#issuecomment-4040867617
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kmein:
> > @KiaraGrouwstra one use-case i found this currently broke is abusing `environment.variables.<name>` to use `"$(cat my-secret)"` - which using `containers` errored like: `/nix/store/*-set-environment: line 6: cat: command not found`, implying for VMs `set-environment` got loaded with `pkgs.coreutils` in scope, yet not for containers. whether that should work is maybe another question entirely, but i've yet to find out why this fails using containers.
>
> For the current implementation of test containers this fails because commands are executed in the containers [by using `nsenter`](https://github.com/applicative-systems/nixpkgs/blob/78100f9077ab50604ab9c9514e442bbc7ac7ca5b/nixos/lib/test-driver/src/test_driver/machine/__init__.py#L1495). `PATH` is initially empty and is only set by sourcing `/etc/profile` which in turn pulls in `/nix/store/*-set-environment`. So you're trying to use things from `PATH` inside something that's initialized together with (i.e. at the same time or possibly later than) the `PATH` itself.

looks like qualifying `cat` like `environment.variables.<name> = "$(${pkgs.coreutils}/bin/cat my-secret)";` works. thanks!
