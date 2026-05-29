From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polymc: init at 8.2-unstable-2026-10-29
Date: Fri, 29 May 2026 20:06:12 +0000
Message-ID: <461881.rc3326662770@nixpkgs.nixlore.dev>
In-Reply-To: <461881.rc3293490673@nixpkgs.nixlore.dev>
References: <461881@nixpkgs.nixlore.dev> <461881.rc3293490673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461881#discussion_r3326662770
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

How about:
```suggestion
    changelog = "https://github.com/PolyMC/PolyMC/releases" + lib.optionalString (finalAttrs.src ? tag) "/tag/${finalAttrs.src.tag}";
```

_instead of_ the reminder comment:

> REMINDER: If you ever bump polymc to a release tag don't forget to adjust the changelog.

?
