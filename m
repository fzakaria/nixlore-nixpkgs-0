From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/displayManager: replace ad-hoc type // { check } overrides
Date: Fri, 29 May 2026 23:04:13 +0000
Message-ID: <525738.rc3327323507@nixpkgs.nixlore.dev>
In-Reply-To: <525738.rc3327167693@nixpkgs.nixlore.dev>
References: <525738@nixpkgs.nixlore.dev> <525738.rc3327167693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525738#discussion_r3327323507
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/default.nix b/nixos/modules/services/display-managers/default.nix
> @@ -101,16 +101,7 @@ in
>        };
>  
>        defaultSession = lib.mkOption {
> -        type = lib.types.nullOr lib.types.str // {
> -          description = "session name";
> -          check =
> -            d:
> -            lib.assertMsg (d != null -> (lib.types.str.check d && lib.elem d cfg.sessionData.sessionNames)) ''

I agree this makes more sense as an assertion than a type check. The fact that `.check` throws (instead of returning `false`) was a bit of a hint in that direction too.

The only thing worth checking is that (now the assertion is lazier) does it still trip in time to prevent unhandled errors? E.g. if `cfg.defaultSession` is invalid, could it error on attempts to read a missing attr or something, long before we check the `config.assertions` option?

If so, `lib.mkAssert` could be a potential workaround. If not, what you have already is ideal.
