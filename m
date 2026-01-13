From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ankiAddons.syntax-highlighting: init at version 2.0.2
Date: Tue, 13 Jan 2026 15:18:38 +0000
Message-ID: <477596.rc2686879115@nixpkgs.nixlore.dev>
In-Reply-To: <477596.patch.428c05fee683@nixpkgs.nixlore.dev>
References: <477596@nixpkgs.nixlore.dev> <477596.patch.428c05fee683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477596#discussion_r2686879115
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anki/addons/syntax-highlighting-ng/default.nix b/pkgs/by-name/an/anki/addons/syntax-highlighting-ng/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +anki-utils.buildAnkiAddon (finalAttrs: {
> +  pname = "syntax-highlighting-ng";
> +  version = "0.0.7";
> +  src = fetchFromGitHub {
> +    owner = "cav71";
> +    repo = "syntax-highlighting-ng";
> +    sparseCheckout = [ "src/syntax_highlighting_ng" ];
> +    tag = "v${finalAttrs.version}";

It looks like the tag upstream is just named `0.0.7`, not `v0.0.7`, right?

```suggestion
    tag = finalAttrs.version;
```
