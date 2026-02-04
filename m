From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ente-web: 1.2.22 -> 1.3.10
Date: Wed, 04 Feb 2026 21:49:31 +0000
Message-ID: <482769.rc2766129872@nixpkgs.nixlore.dev>
In-Reply-To: <482769.patch.5e1b888ad529@nixpkgs.nixlore.dev>
References: <482769@nixpkgs.nixlore.dev> <482769.patch.5e1b888ad529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482769#discussion_r2766129872
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/ente-web/package.nix b/pkgs/by-name/en/ente-web/package.nix
> @@ -19,43 +25,74 @@
> [...]
>  
> -  # Replace hardcoded ente.io urls if desired
> -  postPatch = lib.optionalString (enteMainUrl != null) ''
> -    substituteInPlace \
> -      apps/payments/src/services/billing.ts \
> -      apps/photos/src/pages/shared-albums.tsx \
> -      --replace-fail "https://ente.io" ${lib.escapeShellArg enteMainUrl}
> +  postPatch = [

```suggestion
  postPatch =
```
postPatch should not be a list, but a multiline string and that works onl by accident.
