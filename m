From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lincity: fix darwin
Date: Fri, 17 Oct 2025 02:08:00 +0000
Message-ID: <452710.rc2438022115@nixpkgs.nixlore.dev>
In-Reply-To: <452710.patch.53bae333c58e@nixpkgs.nixlore.dev>
References: <452710@nixpkgs.nixlore.dev> <452710.patch.53bae333c58e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452710#discussion_r2438022115
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lincity/package.nix b/pkgs/by-name/li/lincity/package.nix
> @@ -21,6 +22,8 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-e0y9Ef/Uy+15oKrbJfKxw04lqCARgvuyWc4vRQ/lAV0=";
>    };
>  
> +  nativeBuildInputs = lib.optionals stdenv.isDarwin [ gettext ];

```suggestion
  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ gettext ];
```
