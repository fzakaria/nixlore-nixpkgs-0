From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osu-lazer: add Darwin app bundle support
Date: Thu, 21 May 2026 15:58:50 +0000
Message-ID: <521962.rc3282574997@nixpkgs.nixlore.dev>
In-Reply-To: <521962.patch.1ab09e095d86@nixpkgs.nixlore.dev>
References: <521962@nixpkgs.nixlore.dev> <521962.patch.1ab09e095d86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521962#discussion_r3282574997
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/osu-lazer/package.nix b/pkgs/by-name/os/osu-lazer/package.nix
> @@ -109,6 +134,7 @@ buildDotnetModule rec {
>    meta = {
>      description = "Rhythm is just a *click* away (no score submission or multiplayer, see osu-lazer-bin)";
>      homepage = "https://osu.ppy.sh";
> +    changelog = "https://github.com/ppy/osu/releases";

`meta.changelog` usually points to a specific release:
```suggestion
    changelog = "https://github.com/ppy/osu/releases/tag/${src.tag}";
```

Also there's another type of changelog which is more technical, the latest is at: https://osu.ppy.sh/home/changelog/lazer/2026.518.0
The GitHub release is a list of pull request titles while the forum changelog focuses more on players. If I'd have to chose I'd go with the forum but either is fine :)

Also, can you add the same changelog to `osu-lazer-bin`?
