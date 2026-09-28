From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot-mono: allow using dotnet from environment
Date: Mon, 28 Sep 2026 08:34:22 +0000
Message-ID: <563053.c5866389298@nixpkgs.nixlore.dev>
In-Reply-To: <563053@nixpkgs.nixlore.dev>
References: <563053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563053#issuecomment-5866389298
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sorry for the long wait

> I think it might be better to add a `useDotnetFromEnv` flag, and have it do:
> 
> ```diff
> diff --git a/pkgs/development/tools/godot/common.nix b/pkgs/development/tools/godot/common.nix
> index 30416a828ad9..215d5bb1043f 100644
> --- a/pkgs/development/tools/godot/common.nix
> +++ b/pkgs/development/tools/godot/common.nix
> @@ -844,12 +844,6 @@ let
>                  --replace-fail "Exec=$unwrapped/bin/godot${suffix}" "Exec=$out/bin/godot${suffix}"
>                ln -s "$unwrapped"/share/icons $out/share/
>  
> -              # ensure dotnet hooks get run
> -              echo "${finalAttrs.dotnet-sdk}" >> "$out"/nix-support/propagated-build-inputs
> -
> -              wrapProgram "$out"/libexec/${binary} \
> -                --prefix PATH : "${lib.makeBinPath [ finalAttrs.dotnet-sdk ]}"
> -
>                runHook postInstall
>              '';
>  
> ```
> 
> This seems to work to build `rhythia`, but I haven't tested the program itself.
> 
> This avoids having to rebuild `godot-mono`, and removes the `dotnet-sdk_8` dependency from the wrapper, so you don't end up with both SDKs in the closure.

if I understand correctly, that `useDotnetFromEnv` flag would remove the runtime dependency and make the user have to add their own dotnet to `nativeBuildInputs` or whatnot?

I'm fine with this solution but I'd like to document that in the release notes
