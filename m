From: "wrench-exile-legacy" <wrench-exile-legacy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-desktop: 1.7.27 -> 1.7.29
Date: Tue, 06 Oct 2026 10:31:48 +0000
Message-ID: <569544.rc4194214501@nixpkgs.nixlore.dev>
In-Reply-To: <569544.patch.a9e47a66bd9a@nixpkgs.nixlore.dev>
References: <569544@nixpkgs.nixlore.dev> <569544.patch.a9e47a66bd9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569544#discussion_r4194214501
X-GitHub-Login: wrench-exile-legacy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/ente-desktop/package.nix b/pkgs/by-name/en/ente-desktop/package.nix
> @@ -35,11 +40,44 @@ let
> [...]
> +  ortPlatform =
> +    ortPlatforms.${stdenv.hostPlatform.system}
> +      or (throw "ente-desktop: unsupported system ${stdenv.hostPlatform.system}");
> +  onnxruntime = fetchurl {
> +    url = "https://github.com/ente/ort-packaging/releases/download/ort-${ortVersion}/${ortPlatform.asset}";
> +    inherit (ortPlatform) hash;
> +  };
> +

Although `onnxruntime` is outdated in nixpkgs, we should opt to use it to avoid unnecessary code duplication and to allow us to have a clear dependency tree.

There are ongoing PRs to update `onnxruntime` to the latest version.
- #569116 
- #547208

I was able to build `ente-desktop` using nixpkgs `onnxruntime` and use it without it issue by replacing the line in `desktop/src/main/services/ml-native.ts` which pins it to a specific version.

https://github.com/ente/ente/blob/6785c987bd633deb53c1897ec3510c32937ecefd/desktop/src/main/services/ml-native.ts#L30-L57



```suggestion

```
