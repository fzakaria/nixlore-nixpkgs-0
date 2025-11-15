From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] baballonia: init at 1.1.0.8
Date: Sat, 15 Nov 2025 23:44:58 +0000
Message-ID: <459868.rc2530513093@nixpkgs.nixlore.dev>
In-Reply-To: <459868.patch.f26157ad48fc@nixpkgs.nixlore.dev>
References: <459868@nixpkgs.nixlore.dev> <459868.patch.f26157ad48fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459868#discussion_r2530513093
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/baballonia/package.nix b/pkgs/by-name/ba/baballonia/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +  fetchurl,
> +  stdenv,
> +}:
> +let
> +  internal = fetchurl {
> +    # This URL is weird but this is the primary source
> +    url = "http://217.154.52.44:7771/builds/trainer/1.0.0.0.zip";
> +    sha256 = "sha256:0cfc1r1nwcrkihmi9xn4higybyawy465qa6kpls2bjh9wbl5ys82";

nit:

Using `hash` is preferred over `sha256` for code style consistency. Also, SRI-hashes are more prevalent in the ecosystem, so perhaps it might be a good idea to do that here (`sha256-<base64>` instead of your current hash)
