From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openconnect: add update script
Date: Thu, 15 Jan 2026 21:34:44 +0000
Message-ID: <480375.rc2696040269@nixpkgs.nixlore.dev>
In-Reply-To: <480375@nixpkgs.nixlore.dev>
References: <480375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480375#discussion_r2696040269
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openconnect/common.nix b/pkgs/tools/networking/openconnect/common.nix
> @@ -55,13 +60,18 @@ stdenv.mkDerivation {
>      autoreconfHook
>    ];
>  
> +  passthru.updateScript = unstableGitUpdater {
> +    tagPrefix = "v";
> +  };

`nix-update-script` is more robust


```suggestion
  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
```
