From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polymc: init at 8.2-unstable-2026-10-29
Date: Sat, 23 May 2026 21:14:42 +0000
Message-ID: <461881.rc3293490673@nixpkgs.nixlore.dev>
In-Reply-To: <461881.patch.b7d430b168d4@nixpkgs.nixlore.dev>
References: <461881@nixpkgs.nixlore.dev> <461881.patch.b7d430b168d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461881#discussion_r3293490673
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polymc-unwrapped/package.nix b/pkgs/by-name/po/polymc-unwrapped/package.nix
> @@ -0,0 +1,149 @@
> [...]
> +
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  meta = {
> +    homepage = "https://polymc.org/";
> +    downloadPage = "https://polymc.org/download/";
> +    changelog = "https://github.com/PolyMC/PolyMC/releases";

Typically we link to the version-specific changelog.

E.g. 
```suggestion
    changelog = "https://github.com/PolyMC/PolyMC/releases/tag/${finalAttrs.src.tag}";
```

However, in this case I see we're not targeting a specific tag. So I guess what you have now is fine. Maybe add a comment reminding to update if bumping to a tag?
