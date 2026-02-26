From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.yt-dlp: exclude secretstorage dependency on Darwin
Date: Thu, 26 Feb 2026 14:48:16 +0000
Message-ID: <493943.rc2859459218@nixpkgs.nixlore.dev>
In-Reply-To: <493943.patch.b53b848bce00@nixpkgs.nixlore.dev>
References: <493943@nixpkgs.nixlore.dev> <493943.patch.b53b848bce00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493943#discussion_r2859459218
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yt/yt-dlp/package.nix b/pkgs/by-name/yt/yt-dlp/package.nix
> @@ -13,6 +14,7 @@
>    javascriptSupport ? true,
>    rtmpSupport ? true,
>    withAlias ? false, # Provides bin/youtube-dl for backcompat
> +  dbusSupport ? !stdenvNoCC.hostPlatform.isDarwin,

```suggestion
  withSecretStorage? !stdenvNoCC.hostPlatform.isDarwin,
```
