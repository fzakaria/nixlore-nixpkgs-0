From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs.pkgs.ghostel: fix build on darwin
Date: Mon, 22 Jun 2026 12:12:30 +0000
Message-ID: <534207.rc3452077534@nixpkgs.nixlore.dev>
In-Reply-To: <534207.rc3451721045@nixpkgs.nixlore.dev>
References: <534207@nixpkgs.nixlore.dev> <534207.rc3451721045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534207#discussion_r3452077534
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix
> @@ -47,6 +48,16 @@ let
> [...]
> +    # upstream issue: https://github.com/dakra/ghostel/issues/446
> +    postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
> +      substituteInPlace build.zig \
> +        --replace-fail '.macos => "../ghostel-module.dylib",' \
> +                       '.macos => "ghostel-module.dylib",' \
> +        --replace-fail 'addInstallFile(version_file, "../ghostel-module.version")' \
> +                       'addInstallFile(version_file, "ghostel-module.version")'
> +    '';

It can be built and run after removing a such condition. 
But the `ghostel-module.version` doesn't work really, because it isn't included in the melpa recipe and it isn't installed.
