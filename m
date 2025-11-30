From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] processing: Move to gradle-based build
Date: Sun, 30 Nov 2025 16:25:44 +0000
Message-ID: <466611.rc2574097577@nixpkgs.nixlore.dev>
In-Reply-To: <466611.patch.65cc689085e0@nixpkgs.nixlore.dev>
References: <466611@nixpkgs.nixlore.dev> <466611.patch.65cc689085e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466611#discussion_r2574097577
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/processing/package.nix b/pkgs/by-name/pr/processing/package.nix
> @@ -107,38 +137,36 @@ stdenv.mkDerivation rec {
>      unzip -qo ${jna} -d app/lib/
>      mv app/lib/{jna-5.10.0/dist/jna.jar,}
>      mv app/lib/{jna-5.10.0/dist/jna-platform.jar,}
> +
>      ln -sf ${batik}/* java/libraries/svg/library/
>      cp java/libraries/svg/library/share/java/batik-all-${batik.version}.jar java/libraries/svg/library/batik.jar
> -    echo "tarring ffmpeg"
> -    tar --checkpoint=10000 -czf build/shared/tools/MovieMaker/ffmpeg-5.0.1.gz ${ffmpeg}

Note: I wasn't sure why this was needed before. Is it still required?
