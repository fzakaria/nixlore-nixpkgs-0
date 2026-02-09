From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars: expose `tree-sitter.json`
Date: Mon, 09 Feb 2026 20:07:00 +0000
Message-ID: <442281.rc2784281313@nixpkgs.nixlore.dev>
In-Reply-To: <442281.rc2783311030@nixpkgs.nixlore.dev>
References: <442281@nixpkgs.nixlore.dev> <442281.rc2783311030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442281#discussion_r2784281313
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

noticed that as well but as he is a member of the nix formatting team, I suppose he intented to keep the branches alive. Maybe it's best not to patch grammars in nixpkgs for now and wait for PRs to make it into an upstream release ?
