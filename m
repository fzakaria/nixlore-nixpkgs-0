From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warmup-s3-archives: init at 1.0.0
Date: Sun, 22 Feb 2026 17:00:47 +0000
Message-ID: <492973.rc2838260027@nixpkgs.nixlore.dev>
In-Reply-To: <492973.patch.e70b3fd99c31@nixpkgs.nixlore.dev>
References: <492973@nixpkgs.nixlore.dev> <492973.patch.e70b3fd99c31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492973#discussion_r2838260027
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/warmup-s3-archives/package.nix b/pkgs/by-name/wa/warmup-s3-archives/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    homepage = "https://gitlab.com/philipmw/warmup-s3-archives";
> +    description = "A warmup program that faciliates restoring archived objects from Amazon S3 Glacier storage classes";
> +    mainProgram = "warmup-s3-archives";
> +    platforms = lib.platforms.linux ++ lib.platforms.darwin;

Is there any platform specific code or can this be `all`? Trying to glean some guidance from the [manual](https://nixos.org/manual/nixpkgs/stable/#var-meta-badPlatforms), I believe specifying all is prefered here.
