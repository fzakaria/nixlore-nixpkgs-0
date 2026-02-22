From: "rebmit" <rebmit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zotero: facilitate using mainProgram on darwin
Date: Sun, 22 Feb 2026 07:53:12 +0000
Message-ID: <491451.rc2837333042@nixpkgs.nixlore.dev>
In-Reply-To: <491451.rc2829807767@nixpkgs.nixlore.dev>
References: <491451@nixpkgs.nixlore.dev> <491451.rc2829807767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491451#discussion_r2837333042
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

Just happened to come across this issue. I run into something similar where using a symlink leads to different runtime behavior.

Replacing the symlink with a binary wrapper that `exec` the binary inside the app bundle fixes that issue.

Ref: https://github.com/NixOS/nixpkgs/pull/489364
