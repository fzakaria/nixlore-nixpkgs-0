From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] rocmPackages: 7.2.3 -> 10.1.0
Date: Fri, 23 Oct 2026 09:32:44 +0000
Message-ID: <573885.rc4358117342@nixpkgs.nixlore.dev>
In-Reply-To: <573885.rc4277911097@nixpkgs.nixlore.dev>
References: <573885@nixpkgs.nixlore.dev> <573885.rc4277911097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573885#discussion_r4358117342
X-GitHub-Login: anund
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

```
 > CMake Error at cmake/local.cmake:819 (message):
┃        >   Unknown OLLAMA_LLAMA_BACKENDS entry 'rocm_v10_0'
┃        > Call Stack (most recent call first):
┃        >   CMakeLists.txt:70 (include)
```

https://github.com/ollama/ollama/issues/18435. It may build but it's not clear if that means supported.
