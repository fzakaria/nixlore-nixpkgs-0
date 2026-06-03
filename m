From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm: switch to nodejs-slim
Date: Wed, 03 Jun 2026 09:55:08 +0000
Message-ID: <514575.rc3347520500@nixpkgs.nixlore.dev>
In-Reply-To: <514575.rc3347296302@nixpkgs.nixlore.dev>
References: <514575@nixpkgs.nixlore.dev> <514575.rc3347296302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514575#discussion_r3347520500
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/taler-wallet-core/package.nix b/pkgs/by-name/ta/taler-wallet-core/package.nix
> @@ -61,7 +63,8 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    nativeBuildInputs = [
>      customPython
> -    nodejs_24
> +    nodejs-slim_24
> +    nodejs-slim_24.npm
>      pnpmConfigHook

Because we don't need `corepack`, and IMO there's value in being explicit on the dependencies

(I don't know how realistic that would be, but ideally I'd like to remove dependencies on `nodejs` helper package everywhere in nixpkgs at some point, and only keep it as a user facing utility)
