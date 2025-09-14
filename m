From: "lenianiva" <lenianiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] concourse: init at 7.14.2
Date: Sun, 14 Sep 2025 19:59:01 +0000
Message-ID: <440052.rc2347546999@nixpkgs.nixlore.dev>
In-Reply-To: <440052.rc2347542862@nixpkgs.nixlore.dev>
References: <440052@nixpkgs.nixlore.dev> <440052.rc2347542862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440052#discussion_r2347546999
X-GitHub-Login: lenianiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/concourse/package.nix b/pkgs/by-name/co/concourse/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  inherit version src;
> +
> +  dontConfigure = true;
> +  dontBuild = true;
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    ln -s ${executable}/bin/concourse $out/bin/
> +    ln -s ${cni-plugins}/bin/* $out/bin

This is for the use case of directly running `"${pkgs.concourse}/bin/concourse` with no envvars set. It is not for modules.
