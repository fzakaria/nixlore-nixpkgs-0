From: "mreichardt95" <mreichardt95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awakened-poe-trade: add commandLineArgs
Date: Sun, 08 Mar 2026 12:15:37 +0000
Message-ID: <496108.rc2901753141@nixpkgs.nixlore.dev>
In-Reply-To: <496108.patch.6c5320b6dc61@nixpkgs.nixlore.dev>
References: <496108@nixpkgs.nixlore.dev> <496108.patch.6c5320b6dc61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496108#discussion_r2901753141
X-GitHub-Login: mreichardt95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/awakened-poe-trade/package.nix b/pkgs/by-name/aw/awakened-poe-trade/package.nix
> @@ -43,14 +44,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
>      runHook postInstall
>    '';
>  
>    postFixup = ''
>      makeWrapper ${lib.getExe electron} $out/bin/awakened-poe-trade \
>        --add-flags $out/share/awakened-poe-trade/resources/app.asar \
> +      --add-flags ${lib.escapeShellArgs commandLineArgs} \

If no commandLineArgs are defined this becomes an empty string. The flags needs to be conditional like: 
` ${lib.optionalString (commandLineArgs != [ ]) "--add-flags ${lib.escapeShellArgs commandLineArgs}"} \`
