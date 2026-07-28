From: "pkpbynum" <pkpbynum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/nix: Support local-only store
Date: Tue, 28 Jul 2026 13:37:58 +0000
Message-ID: <536721.rc3665964840@nixpkgs.nixlore.dev>
In-Reply-To: <536721.rc3662690424@nixpkgs.nixlore.dev>
References: <536721@nixpkgs.nixlore.dev> <536721.rc3662690424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536721#discussion_r3665964840
X-GitHub-Login: pkpbynum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/lix.nix b/nixos/modules/programs/lix.nix
> @@ -30,32 +29,22 @@ let
> [...]
>  in
>  
>  {
> -  config = lib.mkIf (cfg.enable && nixPackage.pname == "lix") {
> +  config = lib.mkIf (cfg.daemon.enable && nixPackage.pname == "lix") {
> +    assertions = [
> +      {
> +        assertion = cfg.daemon.enable -> cfg.enable;

Ah yes, partially. I simplified to just asserting `cfg.enable`. `nix.daemon.enable` defaults to `nix.enable`, but it's still possible for a user to set something invalid:
```
nix.daemon.enable = true;
nix.enable = false;
```

I could just change the `lib.mkIf` to `lib.mkIf (cfg.enable && cfg.daemon.enable && nixPackage.pname == "lix")`, but stylistically I prefer the assertion so that a bad `nix.daemon.enable` setting is not silently ignored. wdyt?
