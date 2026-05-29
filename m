From: "nyxar77" <nyxar77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Nocturne: 1.1.1 -> 1.2.1
Date: Fri, 29 May 2026 12:41:45 +0000
Message-ID: <525332.rc3324374720@nixpkgs.nixlore.dev>
In-Reply-To: <525332.rc3321391291@nixpkgs.nixlore.dev>
References: <525332@nixpkgs.nixlore.dev> <525332.rc3321391291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525332#discussion_r3324374720
X-GitHub-Login: nyxar77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nocturne/package.nix b/pkgs/by-name/no/nocturne/package.nix
> @@ -2,94 +2,110 @@
> [...]
>    preFixup = ''
>      gappsWrapperArgs+=(
>        --prefix PATH : ${lib.makeBinPath [ xdg-user-dirs ]}
>        --prefix PYTHONPATH : ${python3.pkgs.makePythonPath finalAttrs.pythonDependencies}
>      )
>    '';
>  
> +  patches = [ ./disable-navidrome-setup.patch ];

nocturne prompts users to install `Navidrome` at runtime if it's not available, breaking the nix store
