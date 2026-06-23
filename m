From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Reapply "pkgs-lib/formats: Use .attrs.json where possible"
Date: Tue, 23 Jun 2026 20:01:03 +0000
Message-ID: <534609.rc3462580075@nixpkgs.nixlore.dev>
In-Reply-To: <534609.rc3461671618@nixpkgs.nixlore.dev>
References: <534609@nixpkgs.nixlore.dev> <534609.rc3461671618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534609#discussion_r3462580075
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -146,14 +146,14 @@ optionalAttrs allowAliases aliases
> [...]
>                nativeBuildInputs = [ jq ];
> -              value = toJSON value;
> +              inherit value;
>                preferLocalBuild = true;
>                __structuredAttrs = true;
>              }
> +            # if value is null, it won't be present in $NIX_ATTRS_JSON_FILE, but jq returns null in that case
> +            # jsonNull test keeps this in check

I like yours better, applied.
