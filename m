From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Add ProjT Launcher
Date: Wed, 19 Nov 2025 22:03:53 +0000
Message-ID: <463237.rc2543709053@nixpkgs.nixlore.dev>
In-Reply-To: <463237.r3484916673@nixpkgs.nixlore.dev>
References: <463237@nixpkgs.nixlore.dev> <463237.r3484916673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463237#discussion_r2543709053
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/projtlauncher-unwrapped/package.nix b/pkgs/by-name/pr/projtlauncher-unwrapped/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +    (lib.cmakeFeature "Launcher_BUILD_PLATFORM" "nixpkgs")
> +  ]
> +  ++ lib.optionals (msaClientID != null) [
> +    (lib.cmakeFeature "Launcher_MSA_CLIENT_ID" (toString msaClientID))
> +  ]
> +  ++ lib.optionals (lib.versionOlder kdePackages.qtbase.version "6") [
> +    (lib.cmakeFeature "Launcher_QT_VERSION_MAJOR" "5")
> +  ]

```suggestion
  (lib.cmakeFeature "Launcher_QT_VERSION_MAJOR" (lib.versions.major kdePackages.qtbase.version))
```
