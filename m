From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetCorePackages.dotnet_{8..10}.vmr: enable separateDebugInfo
Date: Sun, 10 Aug 2025 19:51:46 +0000
Message-ID: <432003.rc2265418274@nixpkgs.nixlore.dev>
In-Reply-To: <432003.patch.bea7bfde4a0e@nixpkgs.nixlore.dev>
References: <432003@nixpkgs.nixlore.dev> <432003.patch.bea7bfde4a0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432003#discussion_r2265418274
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/vmr.nix b/pkgs/development/compilers/dotnet/vmr.nix
> @@ -479,9 +475,6 @@ stdenv.mkDerivation rec {
>      echo ${sigtool} > "$out"/nix-support/manual-sdk-deps
>    '';
>  
> -  # dotnet cli is in the root, so we need to strip from there
> -  # TODO: should we install in $out/share/dotnet?
> -  stripDebugList = [ "." ];

I decided to move everything into lib/.  `stripDebugList = [ "." ]` doesn't work properly because it stops the `$prefix/lib/debug/` check from matching anything in `strip.sh`.
