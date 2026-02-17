From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars: expose `tree-sitter.json`
Date: Tue, 17 Feb 2026 05:23:25 +0000
Message-ID: <442281.rc2815033754@nixpkgs.nixlore.dev>
In-Reply-To: <442281.rc2783311030@nixpkgs.nixlore.dev>
References: <442281@nixpkgs.nixlore.dev> <442281.rc2783311030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442281#discussion_r2815033754
X-GitHub-Login: Stebalien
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

> I added a passthru.checkTreeSitterJson knob that we can use to skip this check. 

How hard would it be to exclude broken `tree-sitter.json` manifest files instead of ignoring errors (possibly gated behind some kind of `excludeBrokenManifest` flag)?
