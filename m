From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ollama: remove `acceleration` option in favor of setting `package`
Date: Wed, 03 Dec 2025 15:37:37 +0000
Message-ID: <466004.rc2585607343@nixpkgs.nixlore.dev>
In-Reply-To: <466004.rc2572293433@nixpkgs.nixlore.dev>
References: <466004@nixpkgs.nixlore.dev> <466004.rc2572293433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466004#discussion_r2585607343
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ollama.nix b/nixos/modules/services/misc/ollama.nix
> @@ -8,7 +8,7 @@ let
>    inherit (lib) literalExpression types;
>  
>    cfg = config.services.ollama;
> -  ollamaPackage = cfg.package.override { inherit (cfg) acceleration; };
> +  ollama = lib.getExe cfg.package;

The other uses are [here in the `ollama-model-loader.service` script](https://github.com/abysssol/nixpkgs/blob/1aa800def6a24855b809c4bc5b4f51bc7fb3f01c/nixos/modules/services/misc/ollama.nix#L328-L347).

``` sh
installed=$('${ollama}' list | '${awk}' 'NR > 1 {print $1}')
```

``` sh
'${ollama}' rm $undeclared
```

``` sh
'${parallel}' --tag '${ollama}' pull ::: ${lib.escapeShellArgs cfg.loadModels}
```

I'm basically just moving the definition to a larger scope so it can be used by the `ollama.service` script as well.

``` diff
+ollama = lib.getExe cfg.package;
```
``` diff
let
   binaryInputs = lib.mapAttrs (_: lib.getExe) {
-    ollama = ollamaPackage;
     parallel = pkgs.parallel;
     awk = pkgs.gawk;
     sed = pkgs.gnused;
   };
   inherit (binaryInputs)
-    ollama
     parallel
     awk
     sed
   ;
```

As such, I feel that it's an improvement, and prefer to keep it.

Were there any other problems, or is it ready to merge?
