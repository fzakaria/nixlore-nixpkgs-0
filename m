From: "bearoffwork" <bearoffwork@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hammerspoon: init at 1.1.0
Date: Thu, 08 Jan 2026 12:32:01 +0000
Message-ID: <477520.rc2672174411@nixpkgs.nixlore.dev>
In-Reply-To: <477520.rc2670836925@nixpkgs.nixlore.dev>
References: <477520@nixpkgs.nixlore.dev> <477520.rc2670836925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477520#discussion_r2672174411
X-GitHub-Login: bearoffwork
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hammerspoon/package.nix b/pkgs/by-name/ha/hammerspoon/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "hammerspoon";
> +  version = "1.1.0";
> +
> +  src = fetchurl {
> +    url = "https://github.com/Hammerspoon/hammerspoon/releases/download/${finalAttrs.version}/Hammerspoon-${finalAttrs.version}.zip";
> +    hash = "sha256-Oe+Qe3mE9s04d41b7jdyq6yL5rSKpGof9detzNQec7U=";
> +  };

Sorry i'm very new to packaging macos apps,
is there a recommended toolchain or pattern in nixpkgs for building obj-c app from source?

hammerspoon is macos GUI app that requires accessibility permission to funciton, AFAIK ad-hoc signing is less ideal with TCC.

I noticed that similar apps like [maccy](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ma/maccy/package.nix) and [rectangle](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/re/rectangle/package.nix) use the upstream binaries, so I followed that pattern. I'm happy to try a source build if there's a preferred way to do it that won't break the app's core functionality!
