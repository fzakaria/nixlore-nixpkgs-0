From: "Sighery" <Sighery@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/syncthing-relay: Support private relays
Date: Fri, 18 Sep 2026 19:43:19 +0000
Message-ID: <541149.rc4050156625@nixpkgs.nixlore.dev>
In-Reply-To: <541149.rc4026165108@nixpkgs.nixlore.dev>
References: <541149@nixpkgs.nixlore.dev> <541149.rc4026165108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541149#discussion_r4050156625
X-GitHub-Login: Sighery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing-relay.nix b/nixos/modules/services/networking/syncthing-relay.nix
> @@ -118,9 +136,20 @@ in
> [...]
> +        LoadCredential = optional (cfg.token != null) "token:${cfg.token}";
> +
>          Restart = "on-failure";
> -        ExecStart = "${pkgs.syncthing-relay}/bin/strelaysrv ${concatStringsSep " " relayOptions}";
>        };
> +
> +      script = ''
> +        ${pkgs.syncthing-relay}/bin/strelaysrv \

I had a look in Noogle. The most promising I was able to find was [`lib.toCommandLineShellGNU`](https://noogle.dev/f/lib/cli/toCommandLineShellGNU/) which would have probably worked. However, the [`extraOptions`](https://github.com/Sighery/nixpkgs/blob/ffff10c478ff779c47a8a2ff62be7810f6129939/nixos/modules/services/networking/syncthing-relay.nix#L118-L125) option in this module takes in an array of strings, something like `[ "--extra-flag1=myval" "--extra-flag2=myotherval" ]` that get appended as is to the final list of flags for the program.

Unless we start parsing that back into an attribute set, which personally I doubt is worth the effort, the only other option would be to change this option into an attribute set, which would be a breaking change, and I doubt it's what we want.

As I see it, if we want to use one of these high-level functions for forming the arguments, we could use `toCommandLineShellGNU` for all the other options, and then at `systemd.services.syncthing-relay.script` we concatenate it with `cfg.extraOptions`.

I honestly don't have any strong opinions one way or the other, so if you think it should be that way, I can change it.

Right now that I can see, the only potentially "injectable" arguments are:
* [`cfg.extraOptions`](https://github.com/NixOS/nixpkgs/blob/a3365ac4cf5f51831bc8f27e2c7ea6c2e48023ae/nixos/modules/services/networking/syncthing-relay.nix#L27): it accepts an arbitrary array of strings from the users
* [`cfg.token`](https://github.com/Sighery/nixpkgs/blob/ffff10c478ff779c47a8a2ff62be7810f6129939/nixos/modules/services/networking/syncthing-relay.nix#L146): it accepts an arbitrary path from the users

All the others are either integer arguments, or if they are string ones, they already get passed through `escapeShellArg`.

For the `token` option, I can add the `escapeShellArg` call on [line 146](https://github.com/Sighery/nixpkgs/blob/ffff10c478ff779c47a8a2ff62be7810f6129939/nixos/modules/services/networking/syncthing-relay.nix#L146), when it gets passed inside `script`. But I'm not sure how to escape (or if it even needs to?) when passing it to `LoadCredential` on [line 139](https://github.com/Sighery/nixpkgs/blob/ffff10c478ff779c47a8a2ff62be7810f6129939/nixos/modules/services/networking/syncthing-relay.nix#L139).
