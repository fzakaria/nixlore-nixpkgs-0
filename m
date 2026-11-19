From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesh-llm, skippy-native-runtime: init at 0.80.0
Date: Thu, 19 Nov 2026 10:07:20 +0000
Message-ID: <571722.rc4627144615@nixpkgs.nixlore.dev>
In-Reply-To: <571722.patch.6c8c3134f8b3@nixpkgs.nixlore.dev>
References: <571722@nixpkgs.nixlore.dev> <571722.patch.6c8c3134f8b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571722#discussion_r4627144615
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mesh-llm/package.nix b/pkgs/by-name/me/mesh-llm/package.nix
> @@ -0,0 +1,370 @@
> [...]
> +  # nvidia-smi comes with the NVIDIA driver instead.
> +  runtimePrograms = lib.optionals rocmSupport [ rocmPackages.rocm-smi ];
> +in
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "mesh-llm";
> +
> +  __structuredAttrs = true;
> +  strictDeps = true;

```suggestion
```
That's already the default with `buildRustPackage`.
