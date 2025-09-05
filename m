From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flux-build: init at 3.0.10
Date: Fri, 05 Sep 2025 05:10:45 +0000
Message-ID: <440282.rc2324115856@nixpkgs.nixlore.dev>
In-Reply-To: <440282.patch.95d4c6bc0b9b@nixpkgs.nixlore.dev>
References: <440282@nixpkgs.nixlore.dev> <440282.patch.95d4c6bc0b9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440282#discussion_r2324115856
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flux-build/package.nix b/pkgs/by-name/fl/flux-build/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    description = "Build and test kustomize overlays with Flux HelmRelease templating";
> +    homepage = "https://github.com/DoodleScheduling/flux-build";
> +    license = licenses.asl20;
> +    changelog = "https://github.com/DoodleScheduling/flux-build/releases/tag/v${version}";
> +    mainProgram = "flux-build";
> +    maintainers = with maintainers; [ MNThomson ];
> +    platforms = platforms.unix;
> +  };

```suggestion
  meta = {
    description = "Build and test kustomize overlays with Flux HelmRelease templating";
    homepage = "https://github.com/DoodleScheduling/flux-build";
    license = lib.licenses.asl20;
    changelog = "https://github.com/DoodleScheduling/flux-build/releases/tag/v${finalAttrs.version}";
    mainProgram = "flux-build";
    maintainers = with lib.maintainers; [ MNThomson ];
    platforms = lib.platforms.unix;
  };
```
1. `with` (especially `with lib`) before attrsets was abused to death in the past and is now frowned upon; before lists it's fine 
2. it's better placed at the bottom of the package recipe
