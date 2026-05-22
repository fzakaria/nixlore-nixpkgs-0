From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] antigravity: rename to antigravity-ide; 1.23.2 -> 2.1.1
Date: Fri, 22 May 2026 13:17:07 +0000
Message-ID: <522168.rc3288622718@nixpkgs.nixlore.dev>
In-Reply-To: <522168.rc3288246053@nixpkgs.nixlore.dev>
References: <522168@nixpkgs.nixlore.dev> <522168.rc3288246053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522168#discussion_r3288622718
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
> @@ -193,8 +195,16 @@ stdenv.mkDerivation (
>          updateScript
>          vscodeVersion
>          ;
> -      fhs = fhs { };
> -      fhsWithPackages = f: fhs { additionalPkgs = f; };
> +      fhs = (fhs { }).overrideAttrs (old: {
> +        strictDeps = true;

> Actually is this actually needed? You added stucturedAtrrs and stictdeps above, doesn't fhs intherits it?

Seems to fail without them:

https://github.com/NixOS/nixpkgs/actions/runs/26289931300/job/77387260084?pr=522168
