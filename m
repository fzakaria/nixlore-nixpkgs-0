From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] whisparr_2: 2.0.0.2151 -> 2.2.0-develop.404, build from source
Date: Mon, 02 Nov 2026 18:00:24 +0000
Message-ID: <580770.rc4445876048@nixpkgs.nixlore.dev>
In-Reply-To: <580770.rc4443374906@nixpkgs.nixlore.dev>
References: <580770@nixpkgs.nixlore.dev> <580770.rc4443374906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580770#discussion_r4445876048
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/whisparr_2/package.nix b/pkgs/by-name/wh/whisparr_2/package.nix
> @@ -1,97 +1,189 @@
>  {
> +  buildDotnetModule,
> +  dotnetCorePackages,
> +  fetchFromGitHub,
> +  fetchYarnDeps,
> +  ffmpeg-headless,

`radarr`/`sonarr` have moved off of `Servarr.FFprobe` on their develop branches; I think we're just waiting for a stable release to get minted with the changes. This build targets a dev release, so it picks up the change early. Hopefully we can drop `servarr-ffmpeg` completely from nixpkgs soon, since it is 4 major versions behind `ffmpeg-headless` at this point.

On `withFFmpeg`, some feedback would actually be very appreciated. I was thinking more about [this comment](https://github.com/NixOS/nixpkgs/pull/541612#discussion_r4135356066) on my source `whisparr_3` build, and I'm not actually sure why we would ever want to use the bundled `ffprobe`, both from a security and simplicity perspective. It seems like it was added to `sonarr` without discussion, copied to `radarr` without discussion, and then I cargo-culted to `whisparr_3`.
