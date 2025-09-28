From: "lenianiva" <lenianiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] concourse: init at 7.14.2
Date: Sun, 28 Sep 2025 06:03:14 +0000
Message-ID: <440052.rc2384568231@nixpkgs.nixlore.dev>
In-Reply-To: <440052.rc2347541981@nixpkgs.nixlore.dev>
References: <440052@nixpkgs.nixlore.dev> <440052.rc2347541981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440052#discussion_r2384568231
X-GitHub-Login: lenianiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/concourse/init.nix b/pkgs/by-name/co/concourse/init.nix
> @@ -0,0 +1,22 @@
> [...]
> +  src = "${src}/cmd/init";
> +  buildInputs = [
> +    glibc.static
> +  ];
> +  buildPhase = ''
> +    mkdir -p $out
> +    gcc -O2 -static -o $out/init init.c
> +  '';

What is the point of doing that? This is a special case where the init "executable" is not meant for running in any environment outside of a container, and I don't want any patching to mess with `init`.
