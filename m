From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discord: fix update blocking on Darwin
Date: Wed, 18 Nov 2026 20:08:28 +0000
Message-ID: <583412.rc4620086348@nixpkgs.nixlore.dev>
In-Reply-To: <583412.patch.81dc1852b7ef@nixpkgs.nixlore.dev>
References: <583412@nixpkgs.nixlore.dev> <583412.patch.81dc1852b7ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583412#discussion_r4620086348
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/discord/darwin.nix b/pkgs/by-name/di/discord/darwin.nix
> @@ -96,26 +98,51 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    rm "$host" "$modules"
>  
>      # wrap executable to $out/bin
>      mkdir -p $out/bin
>      makeWrapper "$out/Applications/${desktopName}.app/Contents/MacOS/${binaryName}" "$out/bin/${binaryName}" \
> -      ${lib.strings.optionalString disableUpdates "--run ${lib.getExe finalAttrs.disableBreakingUpdates}"} \
> -      --run "${finalAttrs.stageModules} \"$out/share/${pname}/modules\"" \
> +      ${lib.strings.optionalString disableUpdates "--run \"${lib.getExe finalAttrs.disableBreakingUpdates} &\""} \

Due to the &, discord could start before this runs if stageModules finishes before this
