From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kcgi: 0.10.8 -> 1.0.1; adopted
Date: Sun, 05 Apr 2026 04:51:29 +0000
Message-ID: <496521.rc3036405552@nixpkgs.nixlore.dev>
In-Reply-To: <496521.rc3012880500@nixpkgs.nixlore.dev>
References: <496521@nixpkgs.nixlore.dev> <496521.rc3012880500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496521#discussion_r3036405552
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kc/kcgi/package.nix b/pkgs/by-name/kc/kcgi/package.nix
> @@ -3,38 +3,47 @@
> [...]
> +  ];
> +  buildInputs = [ zlib ] ++ lib.optionals stdenv.hostPlatform.isLinux [ libbsd ];
>  
>    dontAddPrefix = true;
>  
>    installFlags = [ "DESTDIR=$(out)" ];
>  
> +  passthru.updateScript = nix-update-script { };

as a function of CGI, no
