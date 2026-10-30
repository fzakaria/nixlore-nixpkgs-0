From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnet: use brotli from nixpkgs instead of vendored copy
Date: Fri, 30 Oct 2026 19:02:15 +0000
Message-ID: <579247.rc4427477953@nixpkgs.nixlore.dev>
In-Reply-To: <579247.rc4415629446@nixpkgs.nixlore.dev>
References: <579247@nixpkgs.nixlore.dev> <579247.rc4415629446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579247#discussion_r4427477953
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/source/vmr.nix b/pkgs/development/compilers/dotnet/source/vmr.nix
> @@ -232,6 +234,42 @@ stdenv.mkDerivation {
> [...]
> +    ''
> +    + lib.optionalString (lib.versionAtLeast version "9") ''
> +      # apps that publish with NativeAOT link brotli from nixpkgs
> +      substituteInPlace \
> +        src/runtime/src/coreclr/nativeaot/BuildIntegration/Microsoft.NETCore.Native.Unix.targets \
> +        --replace-fail \
> +        '<LinkerArg Include="-Wl,--as-needed"' \
> +        '<LinkerArg Include="-L${lib.getLib brotli}/lib;-Wl,-rpath,${lib.getLib brotli}/lib" />

> I'm not able to build brotli 1.2.1 for node in nixpkgs on nix-darwin using the upstream patch. Fails in test-worker-memory.js:

@buffyg  Do you mean with this PR?

nixpkgs-review passed for me, and I was able to build `dotnet-sdk_{8..11}.tests`.

Could you give instructions to reproduce?
