From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godsvg: init at 1.0-alpha14
Date: Tue, 10 Feb 2026 17:25:14 +0000
Message-ID: <455707.rc2789286954@nixpkgs.nixlore.dev>
In-Reply-To: <455707.patch.7472c4fcf6f3@nixpkgs.nixlore.dev>
References: <455707@nixpkgs.nixlore.dev> <455707.patch.7472c4fcf6f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455707#discussion_r2789286954
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/godsvg/package.nix b/pkgs/by-name/go/godsvg/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +  passthru.updateScript = nix-update-script { extraArgs = [ "--version=unstable" ]; };
> +
> +  meta = {
> +    homepage = "https://www.godsvg.com/";
> +    description = "A vector graphics application for structured SVG editing";
> +    changelog = "https://www.godsvg.com/article/${
> +      builtins.replaceStrings [ "." ] [ "-" ] finalAttrs.version
> +    }";

```suggestion
    changelog = "https://www.godsvg.com/article/${
      lib.replaceString "." "-" finalAttrs.version
    }";
```
