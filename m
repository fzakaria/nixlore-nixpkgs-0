From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ersatztv-next: init at 0.2.4; ersatztv: 26.11.3 -> 26.11.6, fix default Next engine
Date: Mon, 16 Nov 2026 16:17:21 +0000
Message-ID: <581614.rc4588308458@nixpkgs.nixlore.dev>
In-Reply-To: <581614.patch.9aa8693006d2@nixpkgs.nixlore.dev>
References: <581614@nixpkgs.nixlore.dev> <581614.patch.9aa8693006d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581614#discussion_r4588308458
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/er/ersatztv-next/package.nix b/pkgs/by-name/er/ersatztv-next/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +      patchelf --add-rpath ${
> +        lib.makeLibraryPath [
> +          libva
> +          libvpl
> +          ocl-icd
> +          vulkan-loader
> +        ]
> +      } "$bin"

Nit: I'd make those a `passthru` attribute and read them through `finalPackage`:

```suggestion
      patchelf --add-rpath ${lib.makeLibraryPath finalPackage.passthru.runtimeLibraries} "$bin"
```
