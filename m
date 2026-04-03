From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpm: init at 2026.3
Date: Fri, 03 Apr 2026 11:17:56 +0000
Message-ID: <506150.rc3032486389@nixpkgs.nixlore.dev>
In-Reply-To: <506150.patch.076d153c6d17@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev> <506150.patch.076d153c6d17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150#discussion_r3032486389
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpm/package.nix b/pkgs/by-name/mp/mpm/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +      description = "MATLAB Package Manager";
> +      homepage = "https://www.mathworks.com/products/mpm.html";
> +      license = lib.licenses.unfree;
> +      maintainers = with lib.maintainers; [ djmaxus ];
> +      platforms = [
> +        "aarch64-darwin"
> +        "x86_64-darwin"
> +        "aarch64-linux"

`meta.platforms` includes `x86_64-darwin` and `aarch64-linux`, but the derivation currently fetches only one Darwin binary ("maca64") and one Linux binary ("glnxa64"). If upstream doesn’t provide binaries for those platforms, this should be restricted to the supported ones to avoid Hydra/build farm failures.
```suggestion

```
