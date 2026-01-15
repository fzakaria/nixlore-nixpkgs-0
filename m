From: "JeffDess" <JeffDess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openconnect: add update script
Date: Thu, 15 Jan 2026 23:50:23 +0000
Message-ID: <480375.rc2696371160@nixpkgs.nixlore.dev>
In-Reply-To: <480375.rc2696040269@nixpkgs.nixlore.dev>
References: <480375@nixpkgs.nixlore.dev> <480375.rc2696040269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480375#discussion_r2696371160
X-GitHub-Login: JeffDess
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

I've tried that first but it does not get the version right. Openconnect repo [has one release](https://gitlab.com/openconnect/openconnect/-/releases) (`v8.10`) and last tag is `v9.12`. `nix-update-scripts` always update like this: 

```diff
- 9.12-unstable-2025-11-03
+ 8.10-unstable-2025-11-03
```

`unstableGitUpdater` gets it right and I don't find the extra args to make the former behave. It is worth investigating?
