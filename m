From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] intel-llvm: 7.1.1 -> 7.2.0
Date: Mon, 26 Oct 2026 12:57:05 +0000
Message-ID: <578539.rc4377439818@nixpkgs.nixlore.dev>
In-Reply-To: <578539.patch.4029bcf93343@nixpkgs.nixlore.dev>
References: <578539@nixpkgs.nixlore.dev> <578539.patch.4029bcf93343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578539#discussion_r4377439818
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-llvm/unwrapped.nix b/pkgs/by-name/in/intel-llvm/unwrapped.nix
> @@ -329,6 +329,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    # The SYCL driver only looks for its device libraries (libsycl-*.bc) under
> +    # <bindir>/../lib/dpcpp-<major>/sycl, but they're installed into $lib.
> +    # Without them it silently skips linking them, leaving unresolved calls
> +    # (e.g. bf16 conversions, cmath) in device code.
> +    mkdir -p $out/lib
> +    for dir in $lib/lib/dpcpp-*; do
> +      ln -s "$dir" "$out/lib/$(basename "$dir")"
> +    done

We might want to add a test for this. IIUC the new WIP driver errors when not finding these, so this should work I believe:

```nix
tests.nix:
{
  name = "spir64-new-offload-driver";
  flags = [ "--offload-new-driver" ];
}
```
