From: "kabiroberai" <kabiroberai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xtool: init at 1.24.0
Date: Fri, 02 Oct 2026 00:43:09 +0000
Message-ID: <548520.rc4161869305@nixpkgs.nixlore.dev>
In-Reply-To: <548520@nixpkgs.nixlore.dev>
References: <548520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548520#discussion_r4161869305
X-GitHub-Login: kabiroberai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xa/xadi/package.nix b/pkgs/by-name/xa/xadi/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +    patchShebangs ${dirOf buildScript} ArtifactBundle
> +  ''
> +  + lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    # TODO: https://github.com/xtool-org/xadi/pull/3
> +    # use stdenv's deployment target, which ldc's runtime is built for
> +    substituteInPlace macOS/build.sh --replace-fail 'export MACOSX_DEPLOYMENT_TARGET=11.0' ""
> +    substituteInPlace macOS/build.sh --replace-fail /usr/bin/libtool libtool

landed https://github.com/xtool-org/xadi/pull/3, you should be able to remove the `MACOSX_DEPLOYMENT_TARGET` patch. Also feel free to make a PR to drop the hardcoded libtool path!
