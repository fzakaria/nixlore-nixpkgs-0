From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monaspace: refactor variants into separate packages
Date: Thu, 16 Oct 2025 03:33:58 +0000
Message-ID: <452315.rc2434463867@nixpkgs.nixlore.dev>
In-Reply-To: <452315@nixpkgs.nixlore.dev>
References: <452315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452315#discussion_r2434463867
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/monaspace-frozen/package.nix b/pkgs/by-name/mo/monaspace-frozen/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    "out"
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    pushd Frozen\ Fonts
> +    install -Dm644 **/*.ttf -t $out/share/fonts/truetype

Why using pushd/popd when a single line could be used? Just add the path in the install command line and you won't need them.
