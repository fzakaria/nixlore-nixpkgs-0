From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] windows.sdk: init at 17.14.9+36310.24.-july.2025-
Date: Wed, 30 Jul 2025 18:26:43 +0000
Message-ID: <429005.rc2243551025@nixpkgs.nixlore.dev>
In-Reply-To: <429005.patch.beeafcaa9578@nixpkgs.nixlore.dev>
References: <429005@nixpkgs.nixlore.dev> <429005.patch.beeafcaa9578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429005#discussion_r2243551025
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/windows/msvcSdk/default.nix b/pkgs/os-specific/windows/msvcSdk/default.nix
> @@ -0,0 +1,132 @@
> [...]
> +        shortName = "msvc";
> +        spdxId = "unknown";
> +        url = "https://www.visualstudio.com/license-terms/mt644918/";
> +      };
> +      platforms = lib.platforms.all;
> +      # The arm manifest is missing critical pieces.
> +      broken = stdenvNoCC.hostPlatform.isAarch;
> +    };

https://nixos.org/manual/nixpkgs/unstable/#sec-meta-sourceProvenance
I think this would be
```suggestion
      sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    };
```
