From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wannier90: 3.1.0 -> 4.0.3 and quantum-espresso: 7.5 -> 7.6
Date: Tue, 27 Oct 2026 13:21:34 +0000
Message-ID: <576015.rc4389164855@nixpkgs.nixlore.dev>
In-Reply-To: <576015.patch.a644de319f61@nixpkgs.nixlore.dev>
References: <576015@nixpkgs.nixlore.dev> <576015.patch.a644de319f61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576015#discussion_r4389164855
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wannier90/package.nix b/pkgs/by-name/wa/wannier90/package.nix
> @@ -25,63 +32,52 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -
> +  nativeCheckInputs = [
> +    python3
> +    python3.pkgs.pytest
> +    python3.pkgs.pyaml
> +  ];
> +  preCheck = ''
> +    export OMP_NUM_THREADS=4

```suggestion
    export OMP_NUM_THREADS=2
```
(keep in mind that it will run `max-cores` tests in parallel).
