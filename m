From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polymc: init at 8.2-unstable-2026-10-29
Date: Sat, 23 May 2026 21:20:29 +0000
Message-ID: <461881.rc3293496366@nixpkgs.nixlore.dev>
In-Reply-To: <461881.patch.b7d430b168d4@nixpkgs.nixlore.dev>
References: <461881@nixpkgs.nixlore.dev> <461881.patch.b7d430b168d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461881#discussion_r3293496366
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polymc-unwrapped/package.nix b/pkgs/by-name/po/polymc-unwrapped/package.nix
> @@ -0,0 +1,149 @@
> [...]
> +  '';
> +
> +  postPatch = ''
> +    ### Metadata & branding
> +
> +    substituteInPlace buildconfig/BuildConfig.cpp.in \
> +        --replace-fail "@Launcher_GIT_COMMIT@" ${
> +          if (builtins.hasAttr "rev" finalAttrs.src) && (!builtins.isNull finalAttrs.src.rev) then

Same

```suggestion
          if finalAttrs.src.rev or null != null then
```
