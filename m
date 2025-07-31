From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lsfg-vk{-ui}: init at 1.0.0
Date: Thu, 31 Jul 2025 00:48:10 +0000
Message-ID: <429715.rc2244120599@nixpkgs.nixlore.dev>
In-Reply-To: <429715.patch.701515705416@nixpkgs.nixlore.dev>
References: <429715@nixpkgs.nixlore.dev> <429715.patch.701515705416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429715#discussion_r2244120599
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ls/lsfg-vk/package.nix b/pkgs/by-name/ls/lsfg-vk/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    hash = "sha256-hWpuPH7mKbeMaLaRUwtlkNLy4lOnJEe+yd54L7y2kV0=";
> +    fetchSubmodules = true;
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace VkLayer_LS_frame_generation.json \
> +      --replace "liblsfg-vk.so" "$out/lib/liblsfg-vk.so"
> +  '';

https://github.com/NixOS/nixpkgs/issues/356002

```suggestion
  postPatch = ''
    substituteInPlace VkLayer_LS_frame_generation.json \
      --replace-fail "liblsfg-vk.so" "$out/lib/liblsfg-vk.so"
  '';
```
