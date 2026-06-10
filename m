From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packer: add withPlugins
Date: Wed, 10 Jun 2026 16:51:16 +0000
Message-ID: <529920.rc3390019764@nixpkgs.nixlore.dev>
In-Reply-To: <529920.rc3383169732@nixpkgs.nixlore.dev>
References: <529920@nixpkgs.nixlore.dev> <529920.rc3383169732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529920#discussion_r3390019764
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/packer/extra/mk-packer-plugin.nix b/pkgs/by-name/pa/packer/extra/mk-packer-plugin.nix
> @@ -0,0 +1,74 @@
> [...]
> +          or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
> +      binName = "${src.repo}_v${finalAttrs.version}_${apiVersion}_${suffix}";
> +    in
> +    {
> +
> +      inherit subPackages;
> +
> +      __structuredAttrs = true;

`buildGoModule` does that, but better to be explicit about it
