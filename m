From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] antigravity: rename to antigravity-ide; 1.23.2 -> 2.1.1
Date: Fri, 22 May 2026 15:23:38 +0000
Message-ID: <522168.rc3289406013@nixpkgs.nixlore.dev>
In-Reply-To: <522168.patch.9e3794090106@nixpkgs.nixlore.dev>
References: <522168@nixpkgs.nixlore.dev> <522168.patch.9e3794090106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522168#discussion_r3289406013
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
> @@ -193,8 +195,16 @@ stdenv.mkDerivation (
> [...]
> +        __structuredAttrs = true;
> +      });
> +      fhsWithPackages =
> +        f:
> +        (fhs { additionalPkgs = f; }).overrideAttrs (old: {
> +          strictDeps = true;
> +          __structuredAttrs = true;
> +        });

i'd move this into a new commit for adding strictDeps/structuredAttrs to the `vscode` builder then do the rename commit
