From: "kalmenn" <kalmenn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-option: fails to display `systemd.services` when sub-options have no defined value
Date: Fri, 25 Sep 2026 05:36:21 +0000
Message-ID: <453165.c5827387318@nixpkgs.nixlore.dev>
In-Reply-To: <453165@nixpkgs.nixlore.dev>
References: <453165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453165#issuecomment-5827387318
X-GitHub-Login: kalmenn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into the same error message last night, but while doing something different with the systemd module.

I was trying to make a nixos module for my flake that generates systemd services, but with a `service` option that allows extra options to be passed to the `systemd.services.<name>` definition. But it didn't let me because, no matter what I tried, while merging that `service` submodule with the other options I had set, it complained that `startLimitBurst` and `startLimitInterval` were undefined.

I tried looking into if the fix needed to be done upstream (hence my 3 commits), but it's still one of my first times contributing to nixpkgs so I'm a bit lost. I tried changing the type of these options from `types.int` to `types.nullOr types.int`, but that created a bunch more errors like that:
```
error: The option `systemd.services."acme-my_domain.com".unitConfig.StartLimitIntervalSec' has conflicting definition values:
- In `/nix/store/ndfsvfpvfld33prggxcq0295f5rf69pi-source/nixos/modules/system/boot/systemd.nix': ""
- In `/nix/store/ndfsvfpvfld33prggxcq0295f5rf69pi-source/nixos/modules/security/acme': 0
Use `lib.mkForce value` or `lib.mkDefault value` to change the priority on any of these definitions
```
Fixing that would require a big treewide change, putting all these values through lib.mkDefault. Which I did it with a sed script, but it's making me unsure if it's the right way to do things. After all, none of the other options need to be set with mkDefault, that would make the API behave differently for no apparent reason to the user.
