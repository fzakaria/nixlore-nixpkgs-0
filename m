From: "RatCornu" <RatCornu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] suwayomi-server: refactor + 2.1.1867 -> 2.4.2373; suwayomi-webui: init at 20260929.01
Date: Mon, 07 Sep 2026 16:23:47 +0000
Message-ID: <560397.rc3951383826@nixpkgs.nixlore.dev>
In-Reply-To: <560397.rc3945870392@nixpkgs.nixlore.dev>
References: <560397@nixpkgs.nixlore.dev> <560397.rc3945870392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560397#discussion_r3951383826
X-GitHub-Login: RatCornu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/suwayomi-webui/package.nix b/pkgs/by-name/su/suwayomi-webui/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +    pnpm build-md5
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/share/suwayomi-server
> +    cp buildZip/md5sum $out/share/suwayomi-server

We still need the `build/revision` file for the module to make suwayomi-server find the webui (it checks specifically this file)
