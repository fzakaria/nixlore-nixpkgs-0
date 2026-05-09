From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotiflac: init at 7.1.6
Date: Sat, 09 May 2026 15:36:48 +0000
Message-ID: <486412.rc3213362640@nixpkgs.nixlore.dev>
In-Reply-To: <486412.rc3213342248@nixpkgs.nixlore.dev>
References: <486412@nixpkgs.nixlore.dev> <486412.rc3213342248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486412#discussion_r3213362640
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spotiflac/package.nix b/pkgs/by-name/sp/spotiflac/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall;
> +
> +    install -Dm 0755 build/bin/spotiflac $out/bin/spotiflac
> +
> +    wrapProgram $out/bin/spotiflac \
> +      --prefix PATH : ${lib.makeBinPath [ ffmpeg_7-headless ]}

that will be good, it'll follow what the latest is :)
