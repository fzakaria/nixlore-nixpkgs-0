From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/isponsorblocktv: init module
Date: Sun, 08 Nov 2026 16:58:38 +0000
Message-ID: <543034.rc4507016054@nixpkgs.nixlore.dev>
In-Reply-To: <543034.rc4506938572@nixpkgs.nixlore.dev>
References: <543034@nixpkgs.nixlore.dev> <543034.rc4506938572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543034#discussion_r4507016054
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

It's a good idea, and I had thought about it, but :

It adds the maintenance burden of having to sync these options with the upstream config template (which is fine).

As you point out correctly, the entire config would then need to be generated as a secret file, built on top of the 2 individual secrets. To my knowledge this can't be done in nixpkgs, as it depends on which secret management library is used by the end-user.

Also we'd need to find how to 'convert' the short OTP code shown in the YouTube TV app into the `screen_id` value that's needed here.

So in the end IMO all we can do is add an optional `configFile` option and let the end-user manage it by themselves.
