From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ego: 1.1.7 -> 1.2.0
Date: Wed, 04 Feb 2026 23:39:52 +0000
Message-ID: <478036.rc2766424888@nixpkgs.nixlore.dev>
In-Reply-To: <478036.rc2699290430@nixpkgs.nixlore.dev>
References: <478036@nixpkgs.nixlore.dev> <478036.rc2699290430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478036#discussion_r2766424888
X-GitHub-Login: SuperSandro2000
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

Hmmm 🤔
