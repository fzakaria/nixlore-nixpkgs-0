From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] portable `argv` construction
Date: Thu, 12 Nov 2026 21:15:06 +0000
Message-ID: <583340.rc4556431488@nixpkgs.nixlore.dev>
In-Reply-To: <583340.rc4551341174@nixpkgs.nixlore.dev>
References: <583340@nixpkgs.nixlore.dev> <583340.rc4551341174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583340#discussion_r4556431488
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -2278,6 +2278,106 @@ let
> [...]
> +            let
> +              subdir = dir + "/${name}";
> +            in
> +            tree subdir (if entries.${name} or null == "directory" then builtins.readDir subdir else { })
> +            // {
> +              __functor = _: _: {
> +                imports = [
> +                  (dir + "/${name}.nix")

while [possible](https://github.com/NixOS/nixpkgs/commit/045fdc2b07548ede98599141ddfa00624d9e2f4b), it moves work to consumers that keep a flat option space, like the existing NixOS services.

A flag naturally lives under the (sub-)command it's in scope for, e.g. `connectTo` under `wstunnel client`, so a consumer importing that space flat (as `services.wstunnel.clients.<name>` could, given how well it aligns) has to rebuild the parent's part of the command line (executable, the `client` word, the flag format) itself, which the branch dodged with `mkAliasOptionModule` - that users of the service will notice.

that works out for wstunnel, but where a service mixes flags from several levels in one place (ghostunnel's top-level flags next to `server` ones), flattening means merging the levels again, which is what the current import-the-parent approach already does.
