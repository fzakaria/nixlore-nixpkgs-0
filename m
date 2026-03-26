From: "jetjinser" <jetjinser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix guile hoot binary
Date: Thu, 26 Mar 2026 15:59:50 +0000
Message-ID: <502871.rc2996025585@nixpkgs.nixlore.dev>
In-Reply-To: <502871.patch.0e44b69db033@nixpkgs.nixlore.dev>
References: <502871@nixpkgs.nixlore.dev> <502871.patch.0e44b69db033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502871#discussion_r2996025585
X-GitHub-Login: jetjinser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gu/guile-hoot/package.nix b/pkgs/by-name/gu/guile-hoot/package.nix
> @@ -20,12 +25,37 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-b372dMUsDTa+hYrOwvj+/YcwVP52BCJxwSGRaqSSWZs=";
>    };
>  
> +  buildTools = [
> +    makeWrapper
> +  ];

`buildTools` is unused by `mkDerivation`; `makeWrapper` is already declared in `nativeBuildInputs`.
Its okay to remove it.
