From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] account-utils: init at 1.3.0, nixos/account-utils: init
Date: Wed, 17 Jun 2026 12:44:40 +0000
Message-ID: <453557.rc3428186433@nixpkgs.nixlore.dev>
In-Reply-To: <453557.patch.ad462fc106b0@nixpkgs.nixlore.dev>
References: <453557@nixpkgs.nixlore.dev> <453557.patch.ad462fc106b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453557#discussion_r3428186433
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -1404,7 +1404,7 @@ let
>                {
>                  name = "unix";
>                  control = "sufficient";
> -                modulePath = "${package}/lib/security/pam_unix.so";
> +                modulePath = config.security.pam.pam_unixModulePath;
>                  settings = {
>                    nullok = true;
>                    yescrypt = true;

Settings like these cause a warning on every auth attempt because the new binaries don't accept them. Things still work, but it's a lot of log noise.

I think we can either introduce a new `enableLegacyPAMSettings` option here that the account-utils module sets to false (and other future modules might do too), or we introduce specific override options for each setting (something like `enableYescrypt` and others) and set all of those to false in the account-utils module.
