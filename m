From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] waybar-lyric: 0.12.2 -> 0.14.3
Date: Sun, 21 Dec 2025 15:31:00 +0000
Message-ID: <472931.rc2637898333@nixpkgs.nixlore.dev>
In-Reply-To: <472931.patch.897d6d6f5ba4@nixpkgs.nixlore.dev>
References: <472931@nixpkgs.nixlore.dev> <472931.patch.897d6d6f5ba4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472931#discussion_r2637898333
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waybar-lyric/package.nix b/pkgs/by-name/wa/waybar-lyric/package.nix
> @@ -1,22 +1,38 @@
> [...]
>  
> -  vendorHash = "sha256-JpAlpTHPxPWHBCeegnUVYsM9LjUCuvfFd0JjQpCccaM=";
> +  vendorHash = "sha256-TeAZDSiww9/v3uQl8THJZdN/Ffp+FsZ3TsRStE3ndKA=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X main.Version=${finalAttrs.version}"

Good catch, but please also add `versionCheckHook` to avoid regressions
