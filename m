From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] various: use installFonts hook
Date: Tue, 03 Mar 2026 10:36:39 +0000
Message-ID: <495715.rc2877488772@nixpkgs.nixlore.dev>
In-Reply-To: <495715.rc2877340025@nixpkgs.nixlore.dev>
References: <495715@nixpkgs.nixlore.dev> <495715.rc2877340025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495715#discussion_r2877488772
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/aporetic-bin/package.nix b/pkgs/by-name/ap/aporetic-bin/package.nix
> @@ -18,15 +19,20 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>  
>    nativeBuildInputs = [ installFonts ];
>  
> +  passthru.updateScript = nix-update-script { };

Maybe I'm doing this wrong, but I usually run `nix-shell maintainers/scripts/update.nix --argstr package` from the Nixpkgs root to update a package, and it would give me an error if there's no `passthru.updateScript`.
