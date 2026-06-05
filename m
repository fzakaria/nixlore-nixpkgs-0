From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ollama: 0.24.0 -> 0.30.4
Date: Fri, 05 Jun 2026 10:56:22 +0000
Message-ID: <527892.rc3362169201@nixpkgs.nixlore.dev>
In-Reply-To: <527892.patch.6432d78bff4d@nixpkgs.nixlore.dev>
References: <527892@nixpkgs.nixlore.dev> <527892.patch.6432d78bff4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527892#discussion_r3362169201
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
> @@ -181,6 +192,10 @@ goBuild (finalAttrs: {
>    ]
>    ++ lib.optionals enableVulkan [
>      ccache
> +    # ggml-vulkan/CMakeLists.txt does `find_package(SPIRV-Headers REQUIRED)`
> +    # at configure time (it builds shader code into the vulkan backend).
> +    # Header-only — nativeBuildInputs is the right slot.

I am not sure if it matters if libraries are header only or not where they belong. We should verify this with strictDeps = true.
