From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpu-x: fix build
Date: Thu, 01 Jan 2026 12:24:55 +0000
Message-ID: <475867.rc2656323433@nixpkgs.nixlore.dev>
In-Reply-To: <475867.patch.d3e663a4a7d8@nixpkgs.nixlore.dev>
References: <475867@nixpkgs.nixlore.dev> <475867.patch.d3e663a4a7d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475867#discussion_r2656323433
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cp/cpu-x/package.nix b/pkgs/by-name/cp/cpu-x/package.nix
> @@ -48,6 +43,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  postPatch = ''
> +    # https://github.com/TheTumultuousUnicornOfDarkness/CPU-X/pull/402
> +    # FIXME: remove in the next version
> +    substituteInPlace src/core/bandwidth/OOC/utility-x86-64bit.asm \
> +      --replace-fail "cpu	ia64" "cpu	default"
> +    substituteInPlace src/core/bandwidth/routines-x86-64bit.asm \
> +      --replace-fail "cpu	ia64" "cpu	default"
> +  '';

```suggestion
    substituteInPlace src/core/bandwidth/{OOC/utility,routines}-x86-64bit.asm \
      --replace-fail "cpu	ia64" "cpu	default"
  '';
```
