From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hplipWithPlugin: remove assert
Date: Mon, 21 Jul 2025 16:31:02 +0000
Message-ID: <427183.rc2219691837@nixpkgs.nixlore.dev>
In-Reply-To: <427183.rc2219660085@nixpkgs.nixlore.dev>
References: <427183@nixpkgs.nixlore.dev> <427183.rc2219660085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427183#discussion_r2219691837
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hp/hplip/package.nix b/pkgs/by-name/hp/hplip/package.nix
> @@ -362,13 +356,7 @@ python3Packages.buildPythonApplication {
> [...]
> -    platforms = [
> -      "i686-linux"
> -      "x86_64-linux"
> -      "armv6l-linux"
> -      "armv7l-linux"
> -      "aarch64-linux"
> -    ];
> +    platforms = lib.attrNames hplipPlatforms;

Hm, I think the change is correct. Here are my thoughts:
- The `platforms = lib.attrNames hplipPlatforms` change is exactly the same, the attrset has exactly the same keys.
- Thus, we only need to look at whether the assert is identical to matching these platforms.
- The plugin archs are only 4, the platforms 5 - at first glance, there must be a different.
- But there is not, because two of the platforms `armv6l-linux` and `armv7l-linux` map to `arm32`.

Thus, I conclude that the "unsupported system" error will *already* throw in exactly the same cases as the conditional assert for `withPlugin`.
