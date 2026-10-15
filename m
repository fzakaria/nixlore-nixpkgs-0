From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] context-mode: 1.0.143 -> 1.0.169, install the opencode plugin entry
Date: Thu, 15 Oct 2026 21:01:07 +0000
Message-ID: <567569.rc4288234195@nixpkgs.nixlore.dev>
In-Reply-To: <567569.patch.e6453a99006e@nixpkgs.nixlore.dev>
References: <567569@nixpkgs.nixlore.dev> <567569.patch.e6453a99006e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567569#discussion_r4288234195
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/context-mode/package.nix b/pkgs/by-name/co/context-mode/package.nix
> @@ -3,50 +3,104 @@
> [...]
> +    # zod is the plugin's one remaining bare import (zod3tov4.js). Bun
> +    # resolves it by walking up from the importing file, so a node_modules
> +    # dir beside build/ suffices; unpacked rather than symlinked since
> +    # fetchurl yields a tarball, not a loadable module directory.
> +    mkdir -p $out/lib/context-mode/node_modules/zod
> +    tar -xzf ${finalAttrs.passthru.zod} --strip-components=1 -C $out/lib/context-mode/node_modules/zod
> +    # Payload self-references as "context-mode/plugin", resolvable only from
> +    # inside a node_modules directory.

```suggestion
    # Payload self-references as "context-mode/plugin"
```
