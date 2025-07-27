From: "brianmcgillion" <brianmcgillion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vue-language-server: rewrite package to fix the automatic package upgrades
Date: Sun, 27 Jul 2025 02:41:40 +0000
Message-ID: <428590.rc2233601707@nixpkgs.nixlore.dev>
In-Reply-To: <428590.patch.269b5cf9cb7e@nixpkgs.nixlore.dev>
References: <428590@nixpkgs.nixlore.dev> <428590.patch.269b5cf9cb7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428590#discussion_r2233601707
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vu/vue-language-server/package.nix b/pkgs/by-name/vu/vue-language-server/package.nix
> @@ -1,36 +1,73 @@
> [...]
> +    runHook postInstall
> +  '';
>  
> -  passthru.updateScript = ./update.sh;
> +  passthru.updateScript = nix-update-script { };
>  
> -  meta = {
> +  meta = with lib; {

a nit. I think that the general standard is to remove as many `with` statements as possible and to be more explicit with dereference.
