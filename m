From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plot-function: init at unstable-2025-06-26
Date: Sun, 13 Sep 2026 17:43:54 +0000
Message-ID: <562959.rc4000348095@nixpkgs.nixlore.dev>
In-Reply-To: <562959.patch.fcd065d2dff9@nixpkgs.nixlore.dev>
References: <562959@nixpkgs.nixlore.dev> <562959.patch.fcd065d2dff9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562959#discussion_r4000348095
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/openscad-packages/plot-function/default.nix b/pkgs/development/openscad-packages/plot-function/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  openscad,
> +  libName ? null,
> +}:
> +
> +buildOpenSCADPackage (finalAttrs: {
> +  pname = "plot-function";
> +  version = "unstable-2025-06-26";
> +  libName = if libName == null then "plot-function" else libName;

Why not just this?

```suggestion
  libName ? "plot-function",
}:
buildOpenSCADPackage (finalAttrs: {
  pname = "plot-function";
  version = "unstable-2025-06-26";
  inherit libName;
```
