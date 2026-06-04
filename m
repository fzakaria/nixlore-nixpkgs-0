From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/preSwitchChecks: actually set errexit inside check bodies
Date: Thu, 04 Jun 2026 09:51:00 +0000
Message-ID: <527778.rc3355051745@nixpkgs.nixlore.dev>
In-Reply-To: <527778.rc3354872635@nixpkgs.nixlore.dev>
References: <527778@nixpkgs.nixlore.dev> <527778.rc3354872635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527778#discussion_r3355051745
X-GitHub-Login: r-vdp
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

We tested this and unfortunately bash insists on ignoring errexit even in subshells...
