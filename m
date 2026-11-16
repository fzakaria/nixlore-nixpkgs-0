From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ersatztv-next: init at 0.2.4; ersatztv: 26.11.3 -> 26.11.6, fix default Next engine
Date: Mon, 16 Nov 2026 16:22:17 +0000
Message-ID: <581614.rc4588365937@nixpkgs.nixlore.dev>
In-Reply-To: <581614.patch.b7ead8f5f1a5@nixpkgs.nixlore.dev>
References: <581614@nixpkgs.nixlore.dev> <581614.patch.b7ead8f5f1a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581614#discussion_r4588365937
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/er/ersatztv/package.nix b/pkgs/by-name/er/ersatztv/package.nix
> @@ -43,12 +46,20 @@ buildDotnetModule rec {
> [...]
> +    "ETV_NEXT_FOLDER"
> +    "${ersatztv-next}/bin"
>    ];
>  
> -  passthru.updateScript = ./update.sh;
> +  passthru = {
> +    updateScript = ./update.sh;
> +    tests = { inherit (nixosTests) ersatztv; };

Same, it could be in the same commit (`ersatztv{,-next}: add passthru.tests`).
