From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] repath-studio: add nixos test
Date: Fri, 27 Feb 2026 06:39:48 +0000
Message-ID: <494608.rc2862804292@nixpkgs.nixlore.dev>
In-Reply-To: <494608.patch.093d78df58f5@nixpkgs.nixlore.dev>
References: <494608@nixpkgs.nixlore.dev> <494608.patch.093d78df58f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494608#discussion_r2862804292
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/repath-studio/package.nix b/pkgs/by-name/re/repath-studio/package.nix
> @@ -190,6 +192,7 @@ buildNpmPackage (finalAttrs: {
>    ];
>  
>    passthru.updateScript = ./update.sh;
> +  passthru.tests = nixosTests.repath-studio;

```suggestion
  passthru.tests = { inherit (nixosTests) repath-studio; };
```

Also consider merging two passthru together.
