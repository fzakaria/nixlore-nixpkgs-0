From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kcgi: 0.10.8 -> 1.0.1; adopted
Date: Tue, 31 Mar 2026 00:48:39 +0000
Message-ID: <496521.rc3012880500@nixpkgs.nixlore.dev>
In-Reply-To: <496521.patch.f46eb373ddd7@nixpkgs.nixlore.dev>
References: <496521@nixpkgs.nixlore.dev> <496521.patch.f46eb373ddd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496521#discussion_r3012880500
X-GitHub-Login: Prince213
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

Have you tested if this works?
