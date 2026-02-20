From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdarr: init at 2.58.02
Date: Fri, 20 Feb 2026 00:26:23 +0000
Message-ID: <489388.rc2830786402@nixpkgs.nixlore.dev>
In-Reply-To: <489388.r3829196773@nixpkgs.nixlore.dev>
References: <489388@nixpkgs.nixlore.dev> <489388.r3829196773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489388#discussion_r2830786402
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/td/tdarr-server/package.nix b/pkgs/by-name/td/tdarr-server/package.nix
> @@ -0,0 +1,173 @@
> [...]
> +      --run "cd \"\$rootDataPath\"" \
> +      --set-default ffmpegPath "${ffmpeg}/bin/ffmpeg" \
> +      --set-default mkvpropeditPath "${mkvtoolnix}/bin/mkvpropedit" \
> +      --set-default ffprobePath "${ffmpeg}/bin/ffprobe" \
> +      --set-default ccextractorPath "${ccextractor}/bin/ccextractor" \
> +      ${lib.optionalString (
> +        handbrake' != null
> +      ) ''--set-default handbrakePath "${handbrake'}/bin/HandBrakeCLI"''}

```suggestion
      ${lib.optionalString stdenv.hostPlatform.isDarwin ''--set-default handbrakePath "${handbrake}/bin/HandBrakeCLI"''}
```
