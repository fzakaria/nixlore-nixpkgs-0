From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] concourse: init at 7.14.2
Date: Sun, 14 Sep 2025 20:04:49 +0000
Message-ID: <440052.rc2347549253@nixpkgs.nixlore.dev>
In-Reply-To: <440052.rc2347542862@nixpkgs.nixlore.dev>
References: <440052@nixpkgs.nixlore.dev> <440052.rc2347542862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440052#discussion_r2347549253
X-GitHub-Login: stepbrobd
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

use `wrapProgram` instead of linking it into the closure then

for example https://github.com/NixOS/nixpkgs/blob/48ee1c3ccad66215e3709f21a40d9dae5a67fb4c/pkgs/development/compilers/scala/2.x.nix#L61
