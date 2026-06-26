From: "Uzlkav" <Uzlkav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuplot: enable bitmap terminals
Date: Fri, 26 Jun 2026 06:42:07 +0000
Message-ID: <533595.rc3479611048@nixpkgs.nixlore.dev>
In-Reply-To: <533595.r4577225520@nixpkgs.nixlore.dev>
References: <533595@nixpkgs.nixlore.dev> <533595.r4577225520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533595#discussion_r3479611048
X-GitHub-Login: Uzlkav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnuplot/package.nix b/pkgs/by-name/gn/gnuplot/package.nix
> @@ -82,6 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
>    '';
>  
>    configureFlags = [
> +    "--with-bitmap-terminals"

Consider making this overridable
```suggestion
    (if withBitmapTerminals then "--with-bitmap-terminals" else "--whatever-the-disable-option-is")
```
And at the top of the file, add `withBitmapTerminals ? true` to the attr set
