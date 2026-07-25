From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stremio-service: init at 0.1.21
Date: Sat, 25 Jul 2026 18:51:32 +0000
Message-ID: <545675.rc3650814314@nixpkgs.nixlore.dev>
In-Reply-To: <545675.patch.7c51ba2a3ee2@nixpkgs.nixlore.dev>
References: <545675@nixpkgs.nixlore.dev> <545675.patch.7c51ba2a3ee2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545675#discussion_r3650814314
X-GitHub-Login: ilkecan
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

```suggestion
    if [ "$server_version" != "v${finalAttrs.passthru.server.version}" ]; then
      echo "Server version mismatch: expected $server_version, got v${finalAttrs.passthru.server.version}"
      exit 1
    fi

    # replace binary nodejs/ffmpeg with symlinks to the system versions
    rm -rf ./resources/bin/${os}/{ffmpeg,ffprobe,stremio-runtime}
    ln -s ${jellyfin-ffmpeg}/bin/ffmpeg ./resources/bin/${os}/ffmpeg
    ln -s ${jellyfin-ffmpeg}/bin/ffprobe ./resources/bin/${os}/ffprobe
    ln -s ${nodejs}/bin/node ./resources/bin/${os}/stremio-runtime

    # create server.js symlink and server_version.txt
    ln -s ${finalAttrs.passthru.server} ./resources/bin/${os}/server.js
    echo "v${finalAttrs.passthru.server.version}" > ./resources/bin/${os}/server_version.txt
```

Above it is said that `server` should be changed along with the main service version.

If someone downstream wanted to change the version of the main derivation (with `overrideAttrs`), they would also need to update the server; but if referenced bare as `server`, it will always refer to the version defined in this file[^1]. Using `finalAttrs.passthru.server` allows `passthru.server` to also be changed along with the main derivation version.

[^1]: would require overriding the whole `preBuild` by the downstream user
