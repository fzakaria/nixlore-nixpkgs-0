From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pince: init at 0.4.5
Date: Fri, 02 Jan 2026 12:49:25 +0000
Message-ID: <475728.rc2657665147@nixpkgs.nixlore.dev>
In-Reply-To: <475728.rc2656009174@nixpkgs.nixlore.dev>
References: <475728@nixpkgs.nixlore.dev> <475728.rc2656009174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475728#discussion_r2657665147
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pince/package.nix b/pkgs/by-name/pi/pince/package.nix
> @@ -0,0 +1,195 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/share/pince
> +    cp -r * $out/share/pince/
> +
> +    mkdir -p $out/bin
> +    makeWrapper ${pythonEnv}/bin/python $out/bin/pince \

I've been trying this for the last day. I don't think it can work as the internal python program calls GDB separately, for some reason the current one works but the python wrapper doesn't work.

I've tried to debug it and I've just been going around in circles.

If you can fix it I'd be very much happy to learn why, but unfortunately I don't think I can fix this with the knowledge I currently have.
