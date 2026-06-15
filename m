From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs-lib/hocon: use structuredAttrs instead of passAsFile
Date: Mon, 15 Jun 2026 16:36:29 +0000
Message-ID: <530354.rc3415053066@nixpkgs.nixlore.dev>
In-Reply-To: <530354.patch.5cb5028d2d2b@nixpkgs.nixlore.dev>
References: <530354@nixpkgs.nixlore.dev> <530354.patch.5cb5028d2d2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530354#discussion_r3415053066
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats/hocon/default.nix b/pkgs/pkgs-lib/formats/hocon/default.nix
> @@ -171,8 +170,10 @@ in
>                  runHook postInstall
>                '';
>  
> -              passthru.json = writeText "${name}.json" json;
> -            }
> +              __structuredAttrs = true;
> +
> +              passthru.json = writeText "${finalAttrs.name}.json" finalAttrs.json;

1. This could use `writers.writeJSON` to benefit from canonical formatting.
2. I'm not keen on this pattern of shadowing the text-value drv-attr with a file-path passthru-attr

I assume (2) is for backwards compatibility with consumers? We can avoid shadowing by giving the drv-attr a different name that the passthru-attr doesn't shadow.

EDIT: I just noticed this is only showing as a diff because of the `finalAttrs` change. The existing code already had the `passthru.json` shadowing drv-`json`; no action needed.
