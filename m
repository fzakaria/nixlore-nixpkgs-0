From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: add bash completion
Date: Sat, 13 Dec 2025 14:15:25 +0000
Message-ID: <470244.rc2616331255@nixpkgs.nixlore.dev>
In-Reply-To: <470244.patch.92e4e57f997e@nixpkgs.nixlore.dev>
References: <470244@nixpkgs.nixlore.dev> <470244.patch.92e4e57f997e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470244#discussion_r2616331255
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
> @@ -151,6 +153,8 @@ effectiveStdenv.mkDerivation (finalAttrs: {
> 
>      mkdir -p $out/include
>      cp $src/include/llama.h $out/include/
> +
> +    installShellCompletion --cmd llama-server --bash <($out/bin/llama-server --completion-bash)
>    ''

```suggestion
  '' + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
    installShellCompletion --cmd llama-server --bash <($out/bin/llama-server --completion-bash)
  ''
```
