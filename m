From: "rebmit" <rebmit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zotero: facilitate using mainProgram on darwin
Date: Sun, 22 Feb 2026 08:27:09 +0000
Message-ID: <491451.rc2837365805@nixpkgs.nixlore.dev>
In-Reply-To: <491451.patch.0ccb1ec954ba@nixpkgs.nixlore.dev>
References: <491451@nixpkgs.nixlore.dev> <491451.patch.0ccb1ec954ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491451#discussion_r2837365805
X-GitHub-Login: rebmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zotero/package.nix b/pkgs/by-name/zo/zotero/package.nix
> @@ -281,6 +283,7 @@ buildNpmPackage (finalAttrs: {
>      # Copy package contents
>      mkdir -p $out/Applications
>      cp -r app/staging/Zotero.app $out/Applications/
> +    makeWrapper $out/Applications/Zotero.app/Contents/MacOS/zotero $out/bin/zotero

Maybe this should be moved to `postFixup` to avoid double wrapping, since with the current implementation `wrapGAppsHook3` wraps `bin/zotero` again during the `fixupPhase`.
