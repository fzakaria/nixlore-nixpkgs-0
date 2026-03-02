From: "nettika-cat" <nettika-cat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuple: init at 3.2.0
Date: Mon, 02 Mar 2026 12:27:03 +0000
Message-ID: <495506.rc2872173478@nixpkgs.nixlore.dev>
In-Reply-To: <495506.r3875905486@nixpkgs.nixlore.dev>
References: <495506@nixpkgs.nixlore.dev> <495506.r3875905486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495506#discussion_r2872173478
X-GitHub-Login: nettika-cat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuple/linux.nix b/pkgs/by-name/tu/tuple/linux.nix
> @@ -0,0 +1,42 @@
> [...]
> +  dontUnpack = true;
> +  dontBuild = true;
> +  dontPatchELF = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/libexec

Consider replacing these with `install -Dm755 $src $out/libexec/tuple`
