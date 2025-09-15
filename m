From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.bitsandbytes: 0.47.0 -> 0.48.1, support rocm
Date: Mon, 15 Sep 2025 19:02:01 +0000
Message-ID: <443210.rc2349859043@nixpkgs.nixlore.dev>
In-Reply-To: <443210.patch.480f7a5408df@nixpkgs.nixlore.dev>
References: <443210@nixpkgs.nixlore.dev> <443210.patch.480f7a5408df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443210#discussion_r2349859043
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bitsandbytes/default.nix b/pkgs/development/python-modules/bitsandbytes/default.nix
> @@ -1,27 +1,47 @@
> [...]
> +
> +  # Create the gpuTargetString.
> +  gpuTargetString = lib.strings.concatStringsSep ";" (
> +    if gpuTargets != [ ] then
> +      # If gpuTargets is specified, it always takes priority.
> +      gpuTargets
> +    else if rocmSupport then
> +      rocmPackages.clr.gpuTargets

```suggestion
      rocmPackages.clr.localGpuTargets or rocmPackages.clr.gpuTargets
```
