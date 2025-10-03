From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asciijump: init at 1.0.2_beta-12
Date: Fri, 03 Oct 2025 21:36:14 +0000
Message-ID: <446693.rc2403421631@nixpkgs.nixlore.dev>
In-Reply-To: <446693.patch.bcd881808dee@nixpkgs.nixlore.dev>
References: <446693@nixpkgs.nixlore.dev> <446693.patch.bcd881808dee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446693#discussion_r2403421631
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asciijump/package.nix b/pkgs/by-name/as/asciijump/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  meta = {
> +    description = "Small and funny ASCII-art game about ski jumping";
> +    homepage = "https://salsa.debian.org/games-team/asciijump";
> +    changelog = "https://salsa.debian.org/games-team/asciijump/-/blob/${finalAttrs.src.tag}/debian/changelog";
> +    license = lib.licenses.gpl2Plus;
> +    mainProgram = "asciijump";
> +    platforms = lib.platforms.unix;

It builds but crashes immediately on this platform.
```suggestion
    platforms = lib.platforms.unix;
    badPlatforms = [ "aarch64-linux" ]; # realloc() failed ::: Cannot allocate memory
```
