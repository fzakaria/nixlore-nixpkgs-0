From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zotero: facilitate using mainProgram on darwin
Date: Thu, 19 Feb 2026 20:11:22 +0000
Message-ID: <491451.rc2829931775@nixpkgs.nixlore.dev>
In-Reply-To: <491451.rc2829807767@nixpkgs.nixlore.dev>
References: <491451@nixpkgs.nixlore.dev> <491451.rc2829807767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491451#discussion_r2829931775
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zotero/package.nix b/pkgs/by-name/zo/zotero/package.nix
> @@ -281,6 +283,7 @@ buildNpmPackage (finalAttrs: {
>      # Copy package contents
>      mkdir -p $out/Applications
>      cp -r app/staging/Zotero.app $out/Applications/
> +    makeWrapper $out/Applications/Zotero.app/Contents/MacOS/zotero $out/bin/zotero

IMO, `makeWrapper` is meant to be used with flags, that's its primary purpose. I believe using `ln -s` is more than enough here.

Anyway, let's ask @NixOS/darwin-maintainers here.
