From: "lunagl" <lunagl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stalwart: 0.15.5 -> 0.16.10
Date: Fri, 19 Jun 2026 12:09:38 +0000
Message-ID: <531887.rc3442363147@nixpkgs.nixlore.dev>
In-Reply-To: <531887.rc3442042171@nixpkgs.nixlore.dev>
References: <531887@nixpkgs.nixlore.dev> <531887.rc3442042171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531887#discussion_r3442363147
X-GitHub-Login: lunagl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart_0_16/webui.nix b/pkgs/by-name/st/stalwart_0_16/webui.nix
> @@ -0,0 +1,84 @@
> [...]
> +  };
> +
> +  npmDepsHash = "sha256-XusIkv2lSwO/FXy+QsLAtcrSwN28SUa07/kj39Mr+u0=";
> +  __structuredAttrs = true;
> +  nativeBuildInputs = [ gnutar ];
> +
> +  preBuild = ''
> +    rm .env.development

That's what the `prod` toggle is there for, that @debtquity said is useful for debugging purposes. I suggested removing it in favor of letting users set `NODE_ENV`, but in either case we'd probably want to avoid unexpected surprises that might arise from `VITE_API_BASE_URL=http://localhost:8080`.

For debugging, users will want to set
```
VITE_DEBUG_JMAP=true
VITE_DEBUG_FORMS=true
```
so either we mention that that should be done explicitly, or provide a `debug` toggle that adds the three variables at once.

I can't entirely judge all of this because I don't know for what scenario this debugging will be useful.
