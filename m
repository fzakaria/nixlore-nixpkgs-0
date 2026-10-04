From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faugus-launcher: lsfgSupport
Date: Sun, 04 Oct 2026 21:56:21 +0000
Message-ID: <570296.rc4179486546@nixpkgs.nixlore.dev>
In-Reply-To: <570296.patch.c6281946efe6@nixpkgs.nixlore.dev>
References: <570296@nixpkgs.nixlore.dev> <570296.patch.c6281946efe6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570296#discussion_r4179486546
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/faugus-launcher/package.nix b/pkgs/by-name/fa/faugus-launcher/package.nix
> @@ -65,7 +66,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
> [...]
>      substituteInPlace faugus/path_manager.py \
> -      --replace-fail "PathManager.user_data('faugus-launcher/umu-run')" "'${lib.getExe umu-launcher}'" \
> +      --replace-fail "PathManager.user_data('faugus-launcher/umu-run')" "'${lib.getExe umu-launcher}'"
> +  ''
> +  + lib.optionalString lsfgSupport ''
> +    substituteInPlace faugus/path_manager.py \
>        --replace-fail "/usr/lib/extensions/vulkan/lsfgvk/lib/liblsfg-vk.so" "${lsfg-vk}/lib/liblsfg-vk.so" \
>        --replace-fail "/usr/lib/liblsfg-vk.so" "${lsfg-vk}/lib/liblsfg-vk.so"

```suggestion
      --replace-fail "/usr/lib/liblsfg-vk.so" "${lsfg-vk}/lib/liblsfg-vk-layer.so"
```

Doesn't seem to be applying as intended. I think this should fix it.

https://github.com/Faugus/faugus-launcher/blob/0afa3814b45b0795c84f1337353a39c1f0437884/faugus/path_manager.py#L145
