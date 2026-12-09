From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] smithy-language-server: 0.9.0 -> 0.10.0
Date: Wed, 09 Dec 2026 23:25:59 +0000
Message-ID: <599664.rc4865219245@nixpkgs.nixlore.dev>
In-Reply-To: <599664.patch.40fdbf9bcdd7@nixpkgs.nixlore.dev>
References: <599664@nixpkgs.nixlore.dev> <599664.patch.40fdbf9bcdd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599664#discussion_r4865219245
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smithy-language-server/package.nix b/pkgs/by-name/sm/smithy-language-server/package.nix
> @@ -52,6 +60,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      runHook postInstall
>    '';
>  
> +  passthru.updateScript = writeShellScript "update-smithy-language-server" ''
> +    ${lib.getExe nix-update} smithy-language-server
> +    $(nix-build -A smithy-language-server.mitmCache.updateScript --no-out-link)
> +  '';

Does this work as intended? Can't we use the pre-made nix-pdate-script?
