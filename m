From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: use buildFHSEnv to fix krisp
Date: Mon, 10 Aug 2026 22:18:00 +0000
Message-ID: <544831.rc3753825505@nixpkgs.nixlore.dev>
In-Reply-To: <544831.patch.3ab69ab334af@nixpkgs.nixlore.dev>
References: <544831@nixpkgs.nixlore.dev> <544831.patch.3ab69ab334af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544831#discussion_r3753825505
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/darwin.nix b/pkgs/applications/networking/instant-messengers/discord/darwin.nix
> @@ -142,8 +110,8 @@ stdenv.mkDerivation {
>      # wrap executable to $out/bin
>      mkdir -p $out/bin
>      makeWrapper "$out/Applications/${desktopName}.app/Contents/MacOS/${binaryName}" "$out/bin/${binaryName}" \
> -      --run ${lib.getExe disableBreakingUpdates} \
> -      --run "${stageModules} \"$out/Applications/${desktopName}.app/Contents/Resources/modules\"" \
> +    ${lib.strings.optionalString disableUpdates "--run ${lib.getExe finalAttrs.disableBreakingUpdates}"} \

```suggestion
      ${lib.strings.optionalString disableUpdates "--run ${lib.getExe finalAttrs.disableBreakingUpdates}"} \
```
