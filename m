From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bisq2: make Java classpath deterministic
Date: Wed, 29 Jul 2026 16:44:55 +0000
Message-ID: <546683.rc3676337644@nixpkgs.nixlore.dev>
In-Reply-To: <546683.patch.d9497f054c7a@nixpkgs.nixlore.dev>
References: <546683@nixpkgs.nixlore.dev> <546683.patch.d9497f054c7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546683#discussion_r3676337644
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bisq2/package.nix b/pkgs/by-name/bi/bisq2/package.nix
> @@ -151,6 +161,10 @@ stdenv.mkDerivation (finalAttrs: {
>      mkdir -p $out/lib $out/bin
>      cp -r opt/bisq2/lib/app $out/lib
>  
> +    export classpath=$(ls -1 $out/lib/app/ | grep -v desktop-app-launcher.jar | sort | sed -e 's/^/@out@\/lib\/app\//g' | tr '\n' ':')

This seems brittle, would something like
`$(printf ":" $out/lib/app/*desktop-app-launcher.jar* )` work?
