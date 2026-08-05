From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] shotcut: fix build on darwin
Date: Wed, 05 Aug 2026 16:39:24 +0000
Message-ID: <548583.rc3722355894@nixpkgs.nixlore.dev>
In-Reply-To: <548583.patch.3eff938e3cd7@nixpkgs.nixlore.dev>
References: <548583@nixpkgs.nixlore.dev> <548583.patch.3eff938e3cd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548583#discussion_r3722355894
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ml/mlt/package.nix b/pkgs/by-name/ml/mlt/package.nix
> @@ -86,7 +86,7 @@ stdenv.mkDerivation (finalAttrs: {
>      ffmpeg
>      fftw
>      fontconfig
> -    frei0r
> +    (frei0r.override { opencv = opencv4.override { ffmpeg-headless = ffmpeg; }; })

put this in a `let..in` binding or something so updates are easier
