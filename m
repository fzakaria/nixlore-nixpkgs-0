From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oidcwarden: init at 2026.4.2-1
Date: Wed, 17 Jun 2026 20:16:47 +0000
Message-ID: <529851.rc3431172443@nixpkgs.nixlore.dev>
In-Reply-To: <529851.patch.929dd649d08a@nixpkgs.nixlore.dev>
References: <529851@nixpkgs.nixlore.dev> <529851.patch.929dd649d08a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529851#discussion_r3431172443
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oi/oidcwarden/package.nix b/pkgs/by-name/oi/oidcwarden/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  ++ lib.optional (dbBackend == "postgresql") libpq;
> +
> +  buildFeatures = dbBackend;
> +
> +  meta = {
> +    description = "Unofficial Bitwarden-compatible server with OpenID Connect support";
> +    homepage = "https://github.com/Timshel/OIDCWarden";
> +    changelog = "https://github.com/Timshel/OIDCWarden/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/Timshel/OIDCWarden/releases/tag/${finalAttrs.src.tag}";
```
