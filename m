From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnet: use brotli from nixpkgs instead of vendored copy
Date: Thu, 29 Oct 2026 17:22:21 +0000
Message-ID: <579247.rc4415629446@nixpkgs.nixlore.dev>
In-Reply-To: <579247.patch.ca20ab46f0cc@nixpkgs.nixlore.dev>
References: <579247@nixpkgs.nixlore.dev> <579247.patch.ca20ab46f0cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579247#discussion_r4415629446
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

Is this the right thing to do on darwin?  This is the thing I'm most suspicious about for that platform.  I'm running nixpkgs-review on it now.
