From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stalwart: add module-specific `stateVersion`, clean up and switch logging from stdout to journal
Date: Fri, 20 Feb 2026 06:40:55 +0000
Message-ID: <489143.rc2831644340@nixpkgs.nixlore.dev>
In-Reply-To: <489143.patch.28a9274f560b@nixpkgs.nixlore.dev>
References: <489143@nixpkgs.nixlore.dev> <489143.patch.28a9274f560b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489143#discussion_r2831644340
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/stalwart.nix b/nixos/modules/services/mail/stalwart.nix
> @@ -31,6 +32,15 @@ in
> [...]
>  
> +    stateVersion = lib.mkOption {
> +      type = lib.types.str;
> +      description = ''
> +        The version of this module (=version of NixOS) when this module was first enabled on this particular machine, used to maintain compatibility with application data created on older versions of this module.
> +
> +        See {option}`system.stateVersion` for details on the NixOS-global equivalent to this option.
> +      '';

Maybe

```suggestion
      '';
      example = lib.literalMD "current NixOS release version in use (use the latest **release** version on the unstable channel), of the format AA.BB";
```
