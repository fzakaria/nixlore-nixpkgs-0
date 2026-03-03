From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] various: use installFonts hook
Date: Tue, 03 Mar 2026 10:11:07 +0000
Message-ID: <495715.rc2877365412@nixpkgs.nixlore.dev>
In-Reply-To: <495715.patch.a30f38070ee6@nixpkgs.nixlore.dev>
References: <495715@nixpkgs.nixlore.dev> <495715.patch.a30f38070ee6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495715#discussion_r2877365412
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amiri/package.nix b/pkgs/by-name/am/amiri/package.nix
> @@ -20,16 +21,37 @@ stdenvNoCC.mkDerivation rec {
> [...]
>      install -Dm644 {*.html,*.txt,*.md} \
> -      --target-directory=$out/share/doc/${pname}-${version}
> +      --target-directory=$out/share/doc/${finalAttrs.pname}-${finalAttrs.version}
>  
>      runHook postInstall
>    '';
>  
> +  passthru.updateScript = nix-update-script { };

Same comment here too.
