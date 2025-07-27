From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quasar: init at 0-unstable-2024-12-23
Date: Sun, 27 Jul 2025 06:50:51 +0000
Message-ID: <428784.rc2233786392@nixpkgs.nixlore.dev>
In-Reply-To: <428784.patch.50a6b54f416e@nixpkgs.nixlore.dev>
References: <428784@nixpkgs.nixlore.dev> <428784.patch.50a6b54f416e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428784#discussion_r2233786392
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quasar/package.nix b/pkgs/by-name/qu/quasar/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +    done
> +  '';
> +
> +  buildPhase = ''
> +    for f in lv2 vst2 vst3 standalone; do
> +      ninja -f $f.ninja
> +    done
> +  '';

Phases must remain adjustable
```suggestion
  configurePhase = ''
    runHook preConfigure
    for f in lv2 vst2 vst3 standalone; do
      python build-scripts/configure.py $f
      mv build.ninja $f.ninja
    done
    runHook postConfigure
  '';

  buildPhase = ''
    runHook preBuild
    for f in lv2 vst2 vst3 standalone; do
      ninja -f $f.ninja
    done
    runHook postBuild
  '';
```
