From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lego: 4.35.2 -> 5.4.1
Date: Sun, 30 Aug 2026 21:46:54 +0000
Message-ID: <539076.rc3890624914@nixpkgs.nixlore.dev>
In-Reply-To: <539076.rc3890059932@nixpkgs.nixlore.dev>
References: <539076@nixpkgs.nixlore.dev> <539076.rc3890059932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539076#discussion_r3890624914
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
> @@ -309,21 +312,24 @@ let
> [...]
> +          "--ari-disable"
> +        ]
> +        ++ lib.optionals (data.csr == null) [ "--force-cert-domains" ]
>          ++ lib.optionals data.ocspMustStaple [ "--must-staple" ]
>          ++ lib.optionals (data.profile != null) [ "--profile=${data.profile}" ]
>          ++ data.extraLegoRunFlags
>        );
>        renewOpts = lib.escapeShellArgs (

Not without changing behavior. 
`runOpts` is used by the full-run path and intentionally adds `--renew-force`, `--ari-disable`, and `extraLegoRunFlags`. `renewOpts` is used for normal renewal and uses `extraLegoRenewFlags`. Sharing one option set would either force renewal on every timer run or remove flags needed by the full-run path.
