From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ollama: add vulkan acceleration option
Date: Sat, 22 Nov 2025 04:17:41 +0000
Message-ID: <463430.rc2552013865@nixpkgs.nixlore.dev>
In-Reply-To: <463430.rc2551737116@nixpkgs.nixlore.dev>
References: <463430@nixpkgs.nixlore.dev> <463430.rc2551737116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463430#discussion_r2552013865
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
> @@ -268,10 +270,11 @@ goBuild (finalAttrs: {
>        inherit ollama;
>      }
>      // lib.optionalAttrs stdenv.hostPlatform.isLinux {
> -      inherit ollama-rocm ollama-cuda;
> +      inherit ollama-rocm ollama-cuda ollama-vulkan;

It seems to me that 3 commits isn't necessary; switching the order of the commits should be sufficient for the [dependency on `nixosTests.ollama-vulkan`](https://github.com/PaulGrandperrin/nixpkgs/blob/7014a7115579d9537dce78f0f5083006e737fcad/pkgs/by-name/ol/ollama/package.nix#L277) to resolve, which is what I'm guessing you meant (the `ollama-vulkan` on this line (273) is the ollama package, not the service test (line 277)).

Though I'm not even confident that it's a big deal, since the PR as a whole is correct (as far as I can tell), and not many people will be trying to build packages between old commits anyway.
