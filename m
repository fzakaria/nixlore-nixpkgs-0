From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oneMath: init at 0.9
Date: Thu, 07 May 2026 22:33:53 +0000
Message-ID: <514640.rc3205073580@nixpkgs.nixlore.dev>
In-Reply-To: <514640.patch.a27bda6f6212@nixpkgs.nixlore.dev>
References: <514640@nixpkgs.nixlore.dev> <514640.patch.a27bda6f6212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514640#discussion_r3205073580
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/oneMath/package.nix b/pkgs/by-name/on/oneMath/package.nix
> @@ -0,0 +1,162 @@
> [...]
> +    # TODO: See if multiple targets work when building with adaptivecpp
> +    (lib.cmakeFeature "HIP_TARGETS" rocmGpuTarget)
> +  ];
> +
> +  passthru = lib.optionalAttrs rocmSupport { inherit rocmGpuTarget; };
> +
> +  meta = {
> +    changelog = "https://github.com/uxlfoundation/oneMath/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/uxlfoundation/oneMath/releases/tag/${finalAttrs.src.tag}";
```
