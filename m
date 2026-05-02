From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zensical: 0.0.31 -> 0.0.39
Date: Sat, 02 May 2026 16:52:56 +0000
Message-ID: <515780.rc3176931643@nixpkgs.nixlore.dev>
In-Reply-To: <515780.rc3176690328@nixpkgs.nixlore.dev>
References: <515780@nixpkgs.nixlore.dev> <515780.rc3176690328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515780#discussion_r3176931643
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zensical/package.nix b/pkgs/by-name/ze/zensical/package.nix
> @@ -8,27 +8,34 @@
> [...]
>  
> +  propagatedBuildInputs = (
> +    with python3Packages;
> +    [
> +      tomli
> +    ]
> +  );
> +

Because the build failed without it with the following error:

```
  Finished maturinBuildHook
  Running phase: pythonRuntimeDepsCheckHook
  @nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
  Executing pythonRuntimeDepsCheck
  Checking runtime dependencies for zensical-0.0.39-cp310-abi3-macosx_14_0_arm64.whl
    - tomli not installed
 ```
 
 I'm open for suggestions to solve it in another manner, @aljazerzen.
