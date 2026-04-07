From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.options.renderOptionValue: show multi-line strings as plain code blocks
Date: Tue, 07 Apr 2026 13:21:44 +0000
Message-ID: <505254.rc3045266207@nixpkgs.nixlore.dev>
In-Reply-To: <505254.patch.c89e8c4986b2@nixpkgs.nixlore.dev>
References: <505254@nixpkgs.nixlore.dev> <505254.patch.c89e8c4986b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505254#discussion_r3045266207
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -664,12 +664,23 @@ rec {
> [...]
> +        displayLines = if isString v && last lines == "" then take (length lines - 1) lines else lines;
> +        # Multi-line strings would be wrapped in `''...''` by `toPretty`,
> +        # which adds escape sequences (`''` → `'''`, `${` → `''${`) we don't want in docs.
> +        # Show all multi-line strings as plain Nix code blocks instead.
> +        useRawBlock = isString v && length lines > 1;
> +      in
> +      if useRawBlock then
> +        literalMD ("```nix\n" + concatStringsSep "\n" displayLines + "\n```")

This code does not render a Nix *value* to its equivalent `literalExpression`.

The decision tree for users is simple:
- If you want to put a *data* value, just put the value.j
- If you want to put *any behavior whatsoever*, use `literalExpression`.

What this code tries to achieve is the latter use case using the representation, which is asking for trouble.
Indeed any divergence from the existing decision tree would be breaking, complicated, and confusing.
