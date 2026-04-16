From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plakar: fix build by using buildGo125Module; install manpages
Date: Thu, 16 Apr 2026 11:49:59 +0000
Message-ID: <510533.rc3092948588@nixpkgs.nixlore.dev>
In-Reply-To: <510533.patch.dd3b649313d4@nixpkgs.nixlore.dev>
References: <510533@nixpkgs.nixlore.dev> <510533.patch.dd3b649313d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510533#discussion_r3092948588
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plakar/package.nix b/pkgs/by-name/pl/plakar/package.nix
> @@ -31,10 +36,15 @@ buildGoModule (finalAttrs: {
> [...]
>          "TestBTreeScanPebble"
> +        "TestExecuteCmdServerDefault"
>        ];
>      in
>      [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
>  
> +  postInstall = ''
> +    installManPage $(find $src -regex '.*\.[0-9]$')

Are the files really that scattered? Otherwise I would prefer a directory with a few globs?
