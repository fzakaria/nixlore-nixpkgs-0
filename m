From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] unison-ucm: add automatic update script for r-ryantm
Date: Mon, 22 Dec 2025 08:55:11 +0000
Message-ID: <466566.rc2639127750@nixpkgs.nixlore.dev>
In-Reply-To: <466566@nixpkgs.nixlore.dev>
References: <466566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466566#discussion_r2639127750
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unison-ucm/package.nix b/pkgs/by-name/un/unison-ucm/package.nix
> @@ -69,15 +69,17 @@ stdenv.mkDerivation (finalAttrs: {
>        --set UCM_WEB_UI "$out/ui"
>    '';
>  
> -  meta = {
> +  passthru.updateScript = ./update.sh;
> +
> +  meta = with lib; {

`with lib` is not welcomed anymore: https://github.com/NixOS/nixpkgs/issues/208242
