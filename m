From: "wariuccio" <wariuccio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/isponsorblocktv: init module
Date: Mon, 09 Nov 2026 14:33:33 +0000
Message-ID: <543034.rc4513874822@nixpkgs.nixlore.dev>
In-Reply-To: <543034.rc4506938572@nixpkgs.nixlore.dev>
References: <543034@nixpkgs.nixlore.dev> <543034.rc4506938572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543034#discussion_r4513874822
X-GitHub-Login: wariuccio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/isponsorblocktv.nix b/nixos/modules/services/networking/isponsorblocktv.nix
> @@ -0,0 +1,141 @@
> [...]
> +      --property=RestrictAddressFamilies=AF_INET6 \
> +      --property=Conflicts=isponsorblocktv.service \
> +      -- \
> +      ${isponsorblocktv-pkg} --setup --data /var/lib/isponsorblocktv
> +  '';
> +in
> +{
> +  options.services.isponsorblocktv = {

I had a closer look at how the app works and even having an optional `configFile` option would be a bit annoying because https://github.com/dmunozv04/iSponsorBlockTV/blame/6a73a2d9e590f0cc7684036ca8fbf26812ceca0a/src/iSponsorBlockTV/helpers.py#L44 derives the configuration file location from the `--data` command line parameter.

It's a bit annoying having a `StateDirectory` only to hold what it is an essential immutable configuration file but that's the pragmatic choice given what the application code does.

We could get around that by asking upstream to support a `--config` command line option but then we would still need to solve how to generate the file and where to store it. In my system I would solve this by generating the file out of band and then store the secrets with `sops-nix` (maybe with some templating to keep as much as possible in configuration and the bare minimum as actual secrets) but that's not a general solution nor very user-friendly.

All in all considered I think what we have here is a good enough solution
