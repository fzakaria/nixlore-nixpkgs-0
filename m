From: "mosra" <mosra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] magnum: init magnum graphics engine and plugins
Date: Thu, 05 Nov 2026 21:29:51 +0000
Message-ID: <583190.rc4486300473@nixpkgs.nixlore.dev>
In-Reply-To: <583190.patch.f7fc918b7602@nixpkgs.nixlore.dev>
References: <583190@nixpkgs.nixlore.dev> <583190.patch.f7fc918b7602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583190#discussion_r4486300473
X-GitHub-Login: mosra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/magnum-extras/package.nix b/pkgs/by-name/ma/magnum-extras/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  ];
> +
> +  doCheck = true;
> +
> +  # Needed for unit tests trying to use Alsa, which is not available in the sandbox
> +  preCheck = ''
> +    export ALSOFT_DRIVERS=null
> +  '';

Audio shouldn't be used from anything in the extras repository, only the core magnum tests need this.
