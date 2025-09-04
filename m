From: "kqr" <kqr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ee: init at 1.5.2
Date: Thu, 04 Sep 2025 09:50:33 +0000
Message-ID: <440047.rc2321476957@nixpkgs.nixlore.dev>
In-Reply-To: <440047.rc2321438898@nixpkgs.nixlore.dev>
References: <440047@nixpkgs.nixlore.dev> <440047.rc2321438898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440047#discussion_r2321476957
X-GitHub-Login: kqr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ee/ee/package.nix b/pkgs/by-name/ee/ee/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  NIX_CFLAGS_COMPILE = "-DHAS_UNISTD=1 -DHAS_STDLIB=1 -DHAS_SYS_WAIT=1";
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp ee $out/bin/ee
> +  '';
> +
> +  meta = with lib; {

Fixed. The code reads more cleanly without the implicit `lib` too, I think. Thanks!
