From: "rachalaraj" <rachalaraj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stremio-service: init at 0.1.21
Date: Sat, 25 Jul 2026 18:55:18 +0000
Message-ID: <545675.rc3650819939@nixpkgs.nixlore.dev>
In-Reply-To: <545675.rc3650814314@nixpkgs.nixlore.dev>
References: <545675@nixpkgs.nixlore.dev> <545675.rc3650814314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545675#discussion_r3650819939
X-GitHub-Login: rachalaraj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stremio-service/package.nix b/pkgs/by-name/st/stremio-service/package.nix
> @@ -0,0 +1,180 @@
> [...]
> +    rm -rf ./resources/bin/${os}/{ffmpeg,ffprobe,stremio-runtime}
> +    ln -s ${jellyfin-ffmpeg}/bin/ffmpeg ./resources/bin/${os}/ffmpeg
> +    ln -s ${jellyfin-ffmpeg}/bin/ffprobe ./resources/bin/${os}/ffprobe
> +    ln -s ${nodejs}/bin/node ./resources/bin/${os}/stremio-runtime
> +
> +    # create server.js symlink and server_version.txt
> +    ln -s ${server} ./resources/bin/${os}/server.js
> +    echo "v${server.version}" > ./resources/bin/${os}/server_version.txt

Updated `preBuild` to use `finalAttrs.passthru.server` and `finalAttrs.passthru.server.version` as suggested.
