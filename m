From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handbrake: fix failing dependency (ffmpeg)
Date: Thu, 29 Jan 2026 20:45:12 +0000
Message-ID: <485120.rc2743466738@nixpkgs.nixlore.dev>
In-Reply-To: <485120.rc2743333010@nixpkgs.nixlore.dev>
References: <485120@nixpkgs.nixlore.dev> <485120.rc2743333010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485120#discussion_r2743466738
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/handbrake/package.nix b/pkgs/by-name/ha/handbrake/package.nix
> @@ -141,6 +141,11 @@ let
>            "${src}/contrib/ffmpeg/A30-qsv-fixed-BT2020-BT709-conversion.patch"
>            "${src}/contrib/ffmpeg/A31-Parse-EAC3-Atmos-ComplexityIndex-for-MP4-remuxing.patch"
>          ];
> +        postPatch = (old.postPatch or "") + ''
> +          # Apply this fix: https://github.com/FFmpeg/FFmpeg/commit/d8ffec5bf9a2803f55cc0822a97b7815f24bee83
> +          substituteInPlace libavcodec/vlc.c \
> +            --replace-fail 'av_malloc(sizeof(*multi->table) << nb_bits);' 'av_mallocz(sizeof(*multi->table) << nb_bits);'
> +        '';

It is just the generated patch from the commit that you referenced already. This is only really viable if the commit is known to be merged to a main-type branch (otherwise it may be GCed), but if that was the case the patch file could still be temporarily vendored in nixpkgs.

The raw patch is linked from the [commit page](https://git.ffmpeg.org/gitweb/ffmpeg.git/commit/d8ffec5bf9a2803f55cc0822a97b7815f24bee83). On GitHub, can also simply append `.patch?full_index=1` to a commit URL.
