From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ego: 1.1.7 -> 1.2.0
Date: Sat, 17 Jan 2026 00:30:21 +0000
Message-ID: <478036.rc2700427284@nixpkgs.nixlore.dev>
In-Reply-To: <478036.rc2699290430@nixpkgs.nixlore.dev>
References: <478036@nixpkgs.nixlore.dev> <478036.rc2699290430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478036#discussion_r2700427284
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/eg/ego/package.nix b/pkgs/by-name/eg/ego/package.nix
> @@ -5,32 +5,42 @@
> [...]
> +    export LD_LIBRARY_PATH="${lib.makeLibraryPath [ libxcb ]}:$LD_LIBRARY_PATH"
> +  '';
> +
>    postInstall = ''
> -    wrapProgram $out/bin/ego --prefix PATH : ${lib.makeBinPath [ xorg.xhost ]}
> +    wrapProgram $out/bin/ego \
> +      --prefix PATH : ${lib.makeBinPath [ xorg.xhost ]} \
> +      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libxcb ]}

I tried commit 05852c61c399beb8b01ad74c0f31841c651830a5  https://github.com/NixOS/nixpkgs/pull/478036/commits/05852c61c399beb8b01ad74c0f31841c651830a5

It didn't work
```
error: libxcb library could not be loaded
hint: Try installing package that contains library 'libxcb.so'
warning: Successfully fell back to --old-xhost
warning: If you believe this is an error, please report a bug.
```
