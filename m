From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stable-diffusion-cpp: init at master-406-d939f6e
Date: Wed, 10 Dec 2025 16:26:23 +0000
Message-ID: <469575.rc2607356887@nixpkgs.nixlore.dev>
In-Reply-To: <469575.patch.ecc44a126338@nixpkgs.nixlore.dev>
References: <469575@nixpkgs.nixlore.dev> <469575.patch.ecc44a126338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469575#discussion_r2607356887
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stable-diffusion-cpp/package.nix b/pkgs/by-name/st/stable-diffusion-cpp/package.nix
> @@ -0,0 +1,181 @@
> [...]
> +  openclBuildInputs = optionals openclSupport [
> +    clblast
> +  ];
> +
> +  darwinAccel =
> +    if darwin != null && darwin ? apple_sdk_26 then darwin.apple_sdk_26.frameworks.Accelerate else null;
> +
> +  darwinBuildInputs = lib.optionals (darwinAccel != null) [ darwinAccel ];

```suggestion
```
darwin is not null, even not on linux.
