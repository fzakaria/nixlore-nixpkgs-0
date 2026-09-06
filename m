From: "uuxyz" <uuxyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dora-ssr: init at 1.9.2
Date: Sun, 06 Sep 2026 14:59:41 +0000
Message-ID: <559941.rc3944343053@nixpkgs.nixlore.dev>
In-Reply-To: <559941.rc3943726546@nixpkgs.nixlore.dev>
References: <559941@nixpkgs.nixlore.dev> <559941.rc3943726546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559941#discussion_r3944343053
X-GitHub-Login: uuxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dora-ssr/package.nix b/pkgs/by-name/do/dora-ssr/package.nix
> @@ -0,0 +1,219 @@
> [...]
> +    description = "Cross-platform game engine for making 2D and 3D games";
> +    homepage = "https://dora-ssr.net/";
> +    license = [
> +      lib.licenses.mit
> +      lib.licenses.unfreeRedistributable
> +    ];
> +    maintainers = [ lib.maintainers.uuxyz ];
> +    platforms = [

I kept the explicit platform list for now because the derivation currently implements only x86_64 and aarch64 Linux builds:

```nix
platforms = [
  "x86_64-linux"
  "aarch64-linux"
];
```

The [Nixpkgs `meta.platforms` documentation](https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv/meta.chapter.md#var-meta-platforms) defines this as the list of platforms supported by the package. Using `lib.platforms.linux` here would advertise additional Linux architectures that the current architecture mapping rejects as unsupported.

Although upstream Dora supports macOS, this derivation currently uses the Linux-specific build project, dependencies, and runtime configuration. I would prefer to add Darwin after implementing and testing a proper Darwin build path.
