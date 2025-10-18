From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patreon-dl: init at 3.3.1
Date: Sat, 18 Oct 2025 05:30:25 +0000
Message-ID: <453013.rc2441586000@nixpkgs.nixlore.dev>
In-Reply-To: <453013.patch.a0ef726d24e5@nixpkgs.nixlore.dev>
References: <453013@nixpkgs.nixlore.dev> <453013.patch.a0ef726d24e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453013#discussion_r2441586000
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/patreon-dl/package.nix b/pkgs/by-name/pa/patreon-dl/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +      "--set PUPPETEER_BROWSER firefox --set PUPPETEER_EXECUTABLE_PATH \"${firefox}/bin/firefox\""
> +    else
> +      "";
> +  path = lib.makeBinPath (lib.optional useFFmpeg ffmpeg ++ lib.optional useYtDlp yt-dlp);
> +  wrapperArgs = "--set PATH \"${path}\" ${browserConfig}";
> +in
> +
> +buildNpmPackage rec {

consider using finalAttrs here
