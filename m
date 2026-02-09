From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars: expose `tree-sitter.json`
Date: Mon, 09 Feb 2026 20:27:27 +0000
Message-ID: <442281.rc2784366852@nixpkgs.nixlore.dev>
In-Reply-To: <442281.rc2782787136@nixpkgs.nixlore.dev>
References: <442281@nixpkgs.nixlore.dev> <442281.rc2782787136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442281#discussion_r2784366852
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/default.nix b/pkgs/development/tools/parsing/tree-sitter/default.nix
> @@ -162,6 +163,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      PREFIX=$out make install
>      ${lib.optionalString (!enableShared) "rm -f $out/lib/*.so{,.*}"}
>      ${lib.optionalString (!enableStatic) "rm -f $out/lib/*.a"}
> +
> +    mv docs/src/assets/schemas/config.schema.json $out/

I don't know if the other schemas are useful. The `grammar.schema.json` seems like something that might only be useful at build time, not afterwards.

> they are still available via tree-sitter.src, I suspect you install this one to avoid downloading tree-sitter src as well ?

No, I didn't consider this option. I suppose I prefer my approach in case we add a patch that changes the schema (very possible if https://github.com/tree-sitter/tree-sitter/pull/5315 lands for example).
