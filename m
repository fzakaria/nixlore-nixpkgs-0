From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs-lib/hocon: use structuredAttrs instead of passAsFile
Date: Mon, 15 Jun 2026 16:33:48 +0000
Message-ID: <530354.rc3415038566@nixpkgs.nixlore.dev>
In-Reply-To: <530354.patch.5cb5028d2d2b@nixpkgs.nixlore.dev>
References: <530354@nixpkgs.nixlore.dev> <530354.patch.5cb5028d2d2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530354#discussion_r3415038566
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats/hocon/default.nix b/pkgs/pkgs-lib/formats/hocon/default.nix
> @@ -140,20 +140,19 @@ in
> [...]
> -            stdenvNoCC.mkDerivation rec {
> +            stdenvNoCC.mkDerivation (finalAttrs: {
>                inherit name;
>  
>                dontUnpack = true;
>                preferLocalBuild = true;
>  
>                json = builtins.toJSON value;

Does `hocon-generator` have a way of "unwrapping" a JSON field? If so, we could pass the raw nix value without using `toJSON`, and then use `.value` from `$NIX_ATTRS_JSON_FILE`.

One gotcha is if `value` is allowed to be null; if so it'll be _absent_ from `$NIX_ATTRS_JSON_FILE` and would require special-case handling.
