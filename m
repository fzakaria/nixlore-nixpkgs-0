From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] readest: update to 0.12.20, switch Linux builds to CEF and fix URI handling
Date: Mon, 26 Oct 2026 08:44:47 +0000
Message-ID: <574874.rc4375378850@nixpkgs.nixlore.dev>
In-Reply-To: <574874.patch.9c5bb14217a1@nixpkgs.nixlore.dev>
References: <574874@nixpkgs.nixlore.dev> <574874.patch.9c5bb14217a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574874#discussion_r4375378850
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/readest/package.nix b/pkgs/by-name/re/readest/package.nix
> @@ -92,69 +69,154 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +  # Winit's X11 backend loads these dynamically; autoPatchelf cannot discover them.
> +  runtimeDependencies = [
> +    libx11
> +    libxcursor
> +    libxi
> +    libxrandr
> +    libxkbcommon
> +  ];

**style(non-blocking)**

```suggestion
  runtimeDependencies = [
    # Loaded by Winit's X11 backend
    libx11
    libxcursor
    libxi
    libxkbcommon
    libxrandr
  ];
```
