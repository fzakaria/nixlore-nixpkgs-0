From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs-lib/formats: use go-toml instead of yj for toml.generate, go-toml: drop allowGoReference
Date: Wed, 22 Apr 2026 10:20:24 +0000
Message-ID: <512319.rc3123225754@nixpkgs.nixlore.dev>
In-Reply-To: <512319.rc3123069059@nixpkgs.nixlore.dev>
References: <512319@nixpkgs.nixlore.dev> <512319.rc3123069059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512319#discussion_r3123225754
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -461,16 +461,18 @@ optionalAttrs allowAliases aliases
> [...]
>                passAsFile = [ "value" ];
>                preferLocalBuild = true;
>              }
> +            # -use-json-number: preserve JSON ints as TOML ints
> +            # (Go's json.Decoder defaults to float64 for all numbers)
>              ''
> -              yj -jt < "$valuePath" > "$out"
> +              jsontoml -use-json-number < "$valuePath" > "$out"

Not opposed, but could you explain what advantage you see in that? 

We always have it in PATH here, as it's a direct `nativeBuildInputs`
