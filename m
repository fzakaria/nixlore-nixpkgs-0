From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] downkyicore: init at 1.0.23
Date: Sat, 24 Jan 2026 04:31:17 +0000
Message-ID: <483252.rc2723605856@nixpkgs.nixlore.dev>
In-Reply-To: <483252.rc2723551485@nixpkgs.nixlore.dev>
References: <483252@nixpkgs.nixlore.dev> <483252.rc2723551485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483252#discussion_r2723605856
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/downkyicore/package.nix b/pkgs/by-name/do/downkyicore/package.nix
> @@ -0,0 +1,172 @@
> [...]
> +  postInstall = ''
> +    mkdir -p $out/lib/downkyicore/{aria2,ffmpeg}
> +
> +    ln -s ${aria2}/bin/aria2c $out/lib/downkyicore/aria2/aria2c
> +    ln -s ${ffmpeg}/bin/ffmpeg $out/lib/downkyicore/ffmpeg/ffmpeg
> +    ln -s ${ffmpeg}/bin/ffprobe $out/lib/downkyicore/ffmpeg/ffprobe
> +
> +    if [ -f ${aria2}/share/doc/aria2/COPYING ]; then

The upstream repo expects aria2c/ffmpeg binary and copying files, not in path but in hardcoded relative pathes:

https://github.com/search?q=repo%3Ayaobiao131%2Fdownkyicore%20aria2c&type=code

https://github.com/search?q=repo%3Ayaobiao131%2Fdownkyicore+copying&type=code
