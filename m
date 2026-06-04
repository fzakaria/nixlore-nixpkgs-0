From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/preSwitchChecks: actually set errexit inside check bodies
Date: Thu, 04 Jun 2026 09:19:40 +0000
Message-ID: <527778.rc3354872635@nixpkgs.nixlore.dev>
In-Reply-To: <527778.patch.69dc41f08375@nixpkgs.nixlore.dev>
References: <527778@nixpkgs.nixlore.dev> <527778.patch.69dc41f08375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527778#discussion_r3354872635
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/pre-switch-check.nix b/nixos/modules/system/activation/pre-switch-check.nix
> @@ -8,9 +8,18 @@ let
> [...]
> +      (
> +        set -e
>          ${text}
> -      ) >&2 ; then
> +      ) >&2
> +      _rc=$?
> +      set -e
> +      if [ "$_rc" -ne 0 ]; then

Something like this should also work:
```suggestion
      pre_switch_check() ( # <-- use () instead of { } to make it a sub-process
        set -e
        ${text}
      )
      if ! pre_switch_check; then
```
