From: "LilaHummel" <LilaHummel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flac2mp3: init at 1.0.1
Date: Fri, 27 Feb 2026 23:56:21 +0000
Message-ID: <494902.rc2866677355@nixpkgs.nixlore.dev>
In-Reply-To: <494902.rc2865857061@nixpkgs.nixlore.dev>
References: <494902@nixpkgs.nixlore.dev> <494902.rc2865857061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494902#discussion_r2866677355
X-GitHub-Login: LilaHummel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flac2mp3/package.nix b/pkgs/by-name/fl/flac2mp3/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  postFixup = ''
> +    wrapProgram $out/bin/flac2mp3 \
> +      --prefix PERL5LIB : "$out/lib" \
> +      --prefix PATH : "${
> +        lib.makeBinPath [
> +          flac
> +          lame
> +        ]

did you mean `lib.makeBinPath finalAttrs.pa
ssthru.runtimeDeps`?
