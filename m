From: "Letgamer" <Letgamer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] burpsuite: package overhaul, modernization
Date: Sun, 29 Nov 2026 16:16:54 +0000
Message-ID: <586838.rc4732159907@nixpkgs.nixlore.dev>
In-Reply-To: <586838.rc4732099602@nixpkgs.nixlore.dev>
References: <586838@nixpkgs.nixlore.dev> <586838.rc4732099602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586838#discussion_r4732159907
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/burpsuite/package.nix b/pkgs/by-name/bu/burpsuite/package.nix
> @@ -1,96 +1,145 @@
> [...]
>  }:
> +let
> +  chromiumPlatform =
> +    {
> +      "x86_64-linux" = "linux64";
> +      "aarch64-linux" = "linuxarm64";
> +    }
> +    .${stdenvNoCC.hostPlatform.system} or null;

yes, on all other platforms the buildPhase is completely skipped and clicking the "open browser" button in burpsuite will return an error. Everything else will still work on unsupported platforms (e.g. darwin). The reason for that is that Burpsuite only allows the four systems: `x86_64-linux`, `aarch64-linux`, `x86_64-darwin` and `aarch64-darwin` for chromium, but the nixpkgs chromium package only supports `lib.platforms.linux`
