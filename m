From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/isponsorblocktv: init module
Date: Sun, 08 Nov 2026 18:13:14 +0000
Message-ID: <543034.rc4507248162@nixpkgs.nixlore.dev>
In-Reply-To: <543034.rc4506938572@nixpkgs.nixlore.dev>
References: <543034@nixpkgs.nixlore.dev> <543034.rc4506938572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543034#discussion_r4507248162
X-GitHub-Login: gaelj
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

I also thought about converting the setup script from simple package to systemd service to improve discoverability but it doesn't play well with ssh, as it needs the tty.

I have just pushed an additional commit that switches both to DynamicUser, let me know what you think and i'll squash them together.
