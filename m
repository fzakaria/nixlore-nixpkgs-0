From: "jemand771" <jemand771@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: respect cudaCapabilities
Date: Sun, 28 Jun 2026 21:35:01 +0000
Message-ID: <535873.rc3488570147@nixpkgs.nixlore.dev>
In-Reply-To: <535873.rc3487032059@nixpkgs.nixlore.dev>
References: <535873@nixpkgs.nixlore.dev> <535873.rc3487032059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535873#discussion_r3488570147
X-GitHub-Login: jemand771
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blender/package.nix b/pkgs/by-name/bl/blender/package.nix
> @@ -203,6 +204,7 @@ stdenv'.mkDerivation (finalAttrs: {
>    ++ lib.optionals cudaSupport [
>      (lib.cmakeFeature "OPTIX_ROOT_DIR" "${optix}")
>      (lib.cmakeBool "WITH_CYCLES_CUDA_BINARIES" true)
> +    (lib.cmakeFeature "CYCLES_CUDA_BINARIES_ARCH" (lib.concatStringsSep ";" cudaArches))

@ConnorBaker I didn't know about `cmakeCudaArchitecturesString` (thanks!), but its output _isn't_ identical to what I was doing before:

```
nix-repl> outputs.nixosConfigurations.nixbox.pkgs.cudaPackages.flags.realArches
[ "sm_89" ]

nix-repl> outputs.nixosConfigurations.nixbox.pkgs.cudaPackages.flags.cmakeCudaArchitecturesString
"89"
```

the package does _not_ build with the latter. (also see [upstream cmakelists](https://github.com/blender/blender/blob/1f262d6832021d855a643c5c6afbb0ee60194356/CMakeLists.txt#L650-L653)). I can't find what the actual error is, but I assume it's what @amarshall saw

`cudaArches` in params: I don't care/mind, this is just the pattern I saw elsewhere (koboldcpp, ollama)

alphabetical: sure
