From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] animdl: allow click >= 8.2.0, enable across linux and darwin
Date: Sun, 26 Oct 2025 20:34:18 +0000
Message-ID: <454624.rc2464099724@nixpkgs.nixlore.dev>
In-Reply-To: <454624.rc2464086959@nixpkgs.nixlore.dev>
References: <454624@nixpkgs.nixlore.dev> <454624.rc2464086959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454624#discussion_r2464099724
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/animdl/package.nix b/pkgs/by-name/an/animdl/package.nix
> @@ -55,12 +56,12 @@ python3Packages.buildPythonApplication {
> [...]
>      homepage = "https://github.com/justfoolingaround/animdl";
> -    license = licenses.gpl3Only;
> +    license = lib.licenses.gpl3Only;
>      mainProgram = "animdl";
> -    maintainers = with maintainers; [ passivelemon ];
> -    platforms = [ "x86_64-linux" ];
> +    maintainers = with lib.maintainers; [ passivelemon ];
> +    platforms = lib.platforms.linux ++ lib.platforms.darwin;

Thank you for your detailed review, as usual. I always learn some new nuance.
