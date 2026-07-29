From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bisq2: make Java classpath deterministic
Date: Wed, 29 Jul 2026 17:24:35 +0000
Message-ID: <546683.rc3676614733@nixpkgs.nixlore.dev>
In-Reply-To: <546683.rc3676337644@nixpkgs.nixlore.dev>
References: <546683@nixpkgs.nixlore.dev> <546683.rc3676337644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546683#discussion_r3676614733
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bisq2/package.nix b/pkgs/by-name/bi/bisq2/package.nix
> @@ -151,6 +161,10 @@ stdenv.mkDerivation (finalAttrs: {
>      mkdir -p $out/lib $out/bin
>      cp -r opt/bisq2/lib/app $out/lib
>  
> +    export classpath=$(ls -1 $out/lib/app/ | grep -v desktop-app-launcher.jar | sort | sed -e 's/^/@out@\/lib\/app\//g' | tr '\n' ':')

Hmm... I don't see how printf would work.

The objective is to take a directory containing .jar files and convert it into a colon-separated list, while ignoring desktop-app-launcher.jar since it needs to be handled separately.

The .jar files should be listed in the same order regardless of machine, so I'm using `sort` for that. This could lead to breakage, but I expect to notice the issue during package updates, rather than to find out later that it's broken on someone else's machine.

However, perhaps I'm misunderstanding your suggestion. If you don't mind, please elaborate.
