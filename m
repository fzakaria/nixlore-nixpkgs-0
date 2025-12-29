From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tableplus: add linux support
Date: Mon, 29 Dec 2025 13:30:14 +0000
Message-ID: <459230.rc2650975865@nixpkgs.nixlore.dev>
In-Reply-To: <459230.patch.1bac715b6c3b@nixpkgs.nixlore.dev>
References: <459230@nixpkgs.nixlore.dev> <459230.patch.1bac715b6c3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459230#discussion_r2650975865
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tableplus/package.nix b/pkgs/by-name/ta/tableplus/package.nix
> @@ -1,38 +1,11 @@
> [...]
> -    maintainers = with lib.maintainers; [ yamashitax ];
> -    platforms = lib.platforms.darwin;
> -  };
> -})
> +if stdenv.hostPlatform.isDarwin then
> +  pkgs.callPackage ./darwin.nix { }
> +else if stdenv.hostPlatform.isLinux then
> +  pkgs.callPackage ./linux.nix { }

```suggestion
  callPackage ./darwin.nix { }
else if stdenv.hostPlatform.isLinux then
  callPackage ./linux.nix { }
```
