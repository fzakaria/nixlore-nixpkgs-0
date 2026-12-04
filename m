From: "nihaals" <nihaals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rex-terminal, rex-server, rex-terminfo: init
Date: Fri, 04 Dec 2026 10:42:05 +0000
Message-ID: <597185.rc4798710683@nixpkgs.nixlore.dev>
In-Reply-To: <597185@nixpkgs.nixlore.dev>
References: <597185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597185#discussion_r4798710683
X-GitHub-Login: nihaals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/rex-terminfo/package.nix b/pkgs/by-name/re/rex-terminfo/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "rex-terminfo";
> +  version = "1.0.1";
> +
> +  # The binary-only server archives do not include the compiled terminfo entry
> +  src = fetchurl {
> +    url = "https://pkgs.superlogical.com/rex/nix/stable/${finalAttrs.version}.tar.gz";

Not sure what's preferred but you can get the terminfo .ti with `rex terminfo show`. My package during the beta was compiling it myself with `tic`. I made it an output part of the main Rex server package similar to Ghostty's package.
