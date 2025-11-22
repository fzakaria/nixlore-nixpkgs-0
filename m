From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ollama: add vulkan acceleration option
Date: Sat, 22 Nov 2025 09:20:15 +0000
Message-ID: <463430.rc2552714381@nixpkgs.nixlore.dev>
In-Reply-To: <463430.rc2551737116@nixpkgs.nixlore.dev>
References: <463430@nixpkgs.nixlore.dev> <463430.rc2551737116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463430#discussion_r2552714381
X-GitHub-Login: PaulGrandperrin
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

I think there's a circular dependency between those changes but it shouldn't matter because I'm pretty sure this PR will end up as an "atomic" merge commit in master's history.

Then, bisecting master should therefore take this PR whole or none of it.
