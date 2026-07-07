From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] discord: fix Darwin wrapper bypass
Date: Tue, 07 Jul 2026 14:37:55 +0000
Message-ID: <532084.rc3537334417@nixpkgs.nixlore.dev>
In-Reply-To: <532084.patch.b2d320cdb68e@nixpkgs.nixlore.dev>
References: <532084@nixpkgs.nixlore.dev> <532084.patch.b2d320cdb68e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532084#discussion_r3537334417
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/darwin.nix b/pkgs/applications/networking/instant-messengers/discord/darwin.nix
> @@ -137,11 +137,14 @@ stdenv.mkDerivation {
> [...]
> -    # wrap executable to $out/bin
> -    mkdir -p $out/bin
> -    makeWrapper "$out/Applications/${desktopName}.app/Contents/MacOS/${binaryName}" "$out/bin/${binaryName}" \
> +    # Wrap the binary in-place inside the .app bundle
> +    mv "$out/Applications/${desktopName}.app/Contents/MacOS/${binaryName}" \
> +       "$out/Applications/${desktopName}.app/Contents/MacOS/.${binaryName}-wrapped"
> +    makeWrapper "$out/Applications/${desktopName}.app/Contents/MacOS/.${binaryName}-wrapped" \
> +                "$out/Applications/${desktopName}.app/Contents/MacOS/${binaryName}" \

Please use wrapProgram here
