From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] losslesscut: init at 3.68.0
Date: Thu, 14 May 2026 01:30:30 +0000
Message-ID: <519226.rc3238491253@nixpkgs.nixlore.dev>
In-Reply-To: <519226.rc3237410315@nixpkgs.nixlore.dev>
References: <519226@nixpkgs.nixlore.dev> <519226.rc3237410315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519226#discussion_r3238491253
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/losslesscut/package.nix b/pkgs/by-name/lo/losslesscut/package.nix
> @@ -0,0 +1,176 @@
> [...]
> +  lib,
> +  fetchFromGitHub,
> +  stdenv,
> +  yarn-berry_4,
> +  nodejs_24,
> +  electron_39,
> +  makeWrapper,
> +  ffmpeg-headless,

I don't think that's right. The comments are confusing, but these are the libraries that are in `withSmallDeps` but not `withHeadlessDeps`:

- pulseaudio
- sdl2
- vdpau (but vaapi is in headless for some reason?)
- ffplay binary

losslesscut runs ffmpeg/ffprobe as a commandline program to re-encode; none of these are necessary. Put another way, losslesscut is a gui but it doesn't use ffmpeg for any gui work.
