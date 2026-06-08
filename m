From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] brave,brave-beta,brave-nightly,brave-origin-beta,brave-origin-nightly: share builder, init 1.90.114, 1.91.111, 1.91.110, 1.91.111
Date: Mon, 08 Jun 2026 21:33:47 +0000
Message-ID: <513143.rc3376493120@nixpkgs.nixlore.dev>
In-Reply-To: <513143.patch.d75790057cea@nixpkgs.nixlore.dev>
References: <513143@nixpkgs.nixlore.dev> <513143.patch.d75790057cea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513143#discussion_r3376493120
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/brave/make-brave.nix b/pkgs/applications/networking/browsers/brave/make-brave.nix
> @@ -94,6 +104,64 @@ let
> [...]
> +  innerWrapper = fileBase;
> +  # macOS .app bundle name (inside the zip).
> +  darwinApp = fd.darwinStem + channelSpaceSuffix;
> +  # Upstream Exec= target in .desktop files (replaced with our wrapper).
> +  # browser-stable uniquely uses "brave-browser-stable" rather than the plain
> +  # filename stem; every other combination matches `fileBase`.
> +  upstreamBin =
> +    if flavor == "browser" && channel == "stable" then "brave-browser-stable" else fileBase;

`brave-origin` package also has stable in the name, currently the desktop entry is broken, quick fix:
```suggestion
  upstreamBin = if channel == "stable" then "brave-${flavor}-stable" else fileBase;
```
