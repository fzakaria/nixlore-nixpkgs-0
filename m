From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pince: init at 0.4.5
Date: Thu, 01 Jan 2026 00:37:31 +0000
Message-ID: <475728.rc2656009174@nixpkgs.nixlore.dev>
In-Reply-To: <475728.patch.170a204e34cb@nixpkgs.nixlore.dev>
References: <475728@nixpkgs.nixlore.dev> <475728.patch.170a204e34cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475728#discussion_r2656009174
X-GitHub-Login: ghost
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

use buildPythonApplication and makeWrapperArgs
