From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fixed nv-fabricmanager Build Phases
Date: Sat, 14 Feb 2026 16:33:55 +0000
Message-ID: <487858.rc2807661746@nixpkgs.nixlore.dev>
In-Reply-To: <487858.patch.554e2e076720@nixpkgs.nixlore.dev>
References: <487858@nixpkgs.nixlore.dev> <487858.patch.554e2e076720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487858#discussion_r2807661746
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix b/pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix
> @@ -59,9 +61,11 @@ stdenv.mkDerivation rec {
> [...]
> +  '';
>  
> -    for b in $out/bin/*;do
> -      ${ldd} $b | grep -vqz "not found"
> +  checkPhase = ''
> +    for binary in $out/bin/*; do
> +      ${ldd} $binary | grep -vqz "not found"
>      done

Why is the `-z` option used? Also, I know you didn't write this phase, but, I think you can simply run:

```suggestion
    ldd $out/bin/* | grep -vqz "not found"
```

But TBH I'd make this check a bit more verbose - maybe remove `-q` option, and report which binary is problematic.

Also, technically you need to use `ldd` from `nativeCheckInputs` and not `${ldd}`. The latter evaluates to the host platform's `ldd`.
