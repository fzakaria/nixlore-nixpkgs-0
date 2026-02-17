From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars: expose `tree-sitter.json`
Date: Tue, 17 Feb 2026 03:20:55 +0000
Message-ID: <442281.rc2814801822@nixpkgs.nixlore.dev>
In-Reply-To: <442281.rc2783311030@nixpkgs.nixlore.dev>
References: <442281@nixpkgs.nixlore.dev> <442281.rc2783311030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442281#discussion_r2814801822
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
> @@ -17,6 +17,14 @@
>      meta = {
>        license = lib.licenses.mit;
>      };
> +    patches = [
> +      # See corresponding PR to upstream: <https://github.com/polarmutex/tree-sitter-beancount/pull/137>
> +      (fetchpatch {
> +        name = "fix: tree-sitter.json now obeys schema";
> +        url = "https://github.com/polarmutex/tree-sitter-beancount/commit/e470108e34435faecd447eedb502a89fad027336.diff";

Having grammar building depending on some home-grown python package tree-sitter-config makes adding grammar harder since it now needs to satisfy more constraints. 
The treesitter json is new so making it mandatory seems tough. I think one should be able to skip the check: steering away too much from upstream creates issues down the line with non portable code and either maintainers/users not understanding why things work differently even though they run the "same" version.
