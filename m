From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pnpm-fixup-state-db: make it depend on nodejs-slim
Date: Thu, 11 Jun 2026 08:12:38 +0000
Message-ID: <528786.rc3394321248@nixpkgs.nixlore.dev>
In-Reply-To: <528786.rc3391842077@nixpkgs.nixlore.dev>
References: <528786@nixpkgs.nixlore.dev> <528786.rc3391842077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528786#discussion_r3394321248
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/symlink.nix b/pkgs/development/web/nodejs/symlink.nix
> @@ -44,6 +44,10 @@
>                  "man"
>                  "out"
>                  "static"
> +
> +                # Filter out outputs that didn't exist on 25.11
> +                "npm"
> +                "corepack"

I tried to explain it in the commit message of https://github.com/NixOS/nixpkgs/pull/528786/commits/3c9cf6210c625513e2b0f45cfe2e1b8bfd3bf1f2, not sure if I was able to make sense, so let me try again here: Those passthru attrs were added to ease up the transition from 25.11 (where `nodejs` was a standard derivation with regular attributes (e.g. `src`, `nativeBuildInputs`, etc.) that out-of-tree derivation might depend on. As I didn't want to guess which specific attr was needing a passthru, I used `(builtins.attrNames nodejs-slim)` to catch them all, filtering out those that didn't make sense.
I didn't realize it at the time, but that meant creating a passthru for the newly added `npm` and `corepack` outputs; there are two problems with that:

- I'm confident that no one depends on them (because they didn't exist at all in 25.11, i.e. no one needs to migrate away from an inexisting attr/output.
- It makes it very hard (impossible?) to support a `nodejs-slim` argument that could be actually be not slim (i.e. the symlinkJoin derivation) when you actually need npm in your inputs (or Corepack FWIW)

IMO this is backportable in the sense that I'm confident it's not going to break anyone, and it brings the derivation closer to the original intent: those passthru were meant to ease up migration, not get in the way.

That being said, if you have a suggestion on an alternative way to make `pnpm-fixup-state-db` accepts both `nodejs` and `nodejs-slim`, I'm happy to hear it.
