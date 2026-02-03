From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitstatus: Add updateScript and drop with lib.maintainers
Date: Tue, 03 Feb 2026 19:02:24 +0000
Message-ID: <486618.rc2760564707@nixpkgs.nixlore.dev>
In-Reply-To: <486618.rc2760242266@nixpkgs.nixlore.dev>
References: <486618@nixpkgs.nixlore.dev> <486618.rc2760242266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486618#discussion_r2760564707
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitstatus/package.nix b/pkgs/by-name/gi/gitstatus/package.nix
> @@ -133,9 +135,9 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      homepage = "https://github.com/romkatv/gitstatus";
>      license = lib.licenses.gpl3Only;
> -    maintainers = with lib.maintainers; [
> -      mmlb
> -      SuperSandro2000
> +    maintainers = [
> +      lib.maintainers.mmlb
> +      lib.maintainers.SuperSandro2000

I don't feel super strongly about it but the reasoning for dropping top-level `with`s (https://nix.dev/guides/best-practices#with-scopes) seem good enough to just drop them for packages I maintain since its not too bad without `with` anyway.
