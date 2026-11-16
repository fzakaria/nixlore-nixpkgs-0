From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ersatztv-next: init at 0.2.4; ersatztv: 26.11.3 -> 26.11.6, fix default Next engine
Date: Mon, 16 Nov 2026 16:18:02 +0000
Message-ID: <581614.rc4588316144@nixpkgs.nixlore.dev>
In-Reply-To: <581614.patch.9aa8693006d2@nixpkgs.nixlore.dev>
References: <581614@nixpkgs.nixlore.dev> <581614.patch.9aa8693006d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581614#discussion_r4588316144
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/er/ersatztv-next/package.nix b/pkgs/by-name/er/ersatztv-next/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +          libva
> +          libvpl
> +          ocl-icd
> +          vulkan-loader
> +        ]
> +      } "$bin"
> +      addDriverRunpath "$bin"
> +      wrapProgram "$bin" --suffix PATH : ${lib.makeBinPath [ ffmpeg ]}

Same suggestion:

```nix
      wrapProgram "$bin" --suffix PATH : ${lib.makeBinPath finalPackage.passthru.runtimeDeps]}
```
