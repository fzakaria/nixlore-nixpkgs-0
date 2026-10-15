From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] rocmPackages: 7.2.3 -> 10.1.0
Date: Thu, 15 Oct 2026 01:02:03 +0000
Message-ID: <573885.rc4277911097@nixpkgs.nixlore.dev>
In-Reply-To: <573885.patch.386f847733ca@nixpkgs.nixlore.dev>
References: <573885@nixpkgs.nixlore.dev> <573885.patch.386f847733ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573885#discussion_r4277911097
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
> @@ -261,11 +261,27 @@ goBuild (finalAttrs: {
> [...]
> +      # preset (llama/server/CMakePresets.json) + local.cmake branch, then drop
> +      # this remap.
> +      rocmLinuxBackend =
> +        if lib.versionAtLeast rocmMajorVersion "8" then
> +          "rocm_v7_2"
> +        else
> +          "rocm_v${rocmMajorVersion}_${rocmMinorVersion}";
>        llamaBackend =

conditionalizing like this makes little sense when only one rocmPackages variant is in tree
