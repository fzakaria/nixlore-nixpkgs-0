From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osu-lazer: add Darwin app bundle support
Date: Mon, 25 May 2026 19:11:15 +0000
Message-ID: <521962.rc3299632138@nixpkgs.nixlore.dev>
In-Reply-To: <521962.patch.1ab09e095d86@nixpkgs.nixlore.dev>
References: <521962@nixpkgs.nixlore.dev> <521962.patch.1ab09e095d86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521962#discussion_r3299632138
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/osu-lazer/package.nix b/pkgs/by-name/os/osu-lazer/package.nix
> @@ -70,20 +76,41 @@ buildDotnetModule rec {
> [...]
> +
> +      cp ./assets/lazer.png "$OSU_CONTENTS/Resources/AppIcon.png"
> 
> -    ln -sft $out/lib/${pname} ${SDL2}/lib/libSDL2${stdenvNoCC.hostPlatform.extensions.sharedLibrary}
> +      makeWrapper "$out/lib/osu-lazer/osu!" "$OSU_CONTENTS/MacOS/osu!" \
> +        --set OSU_EXTERNAL_UPDATE_PROVIDER 1 \
> +        --set OSU_DISABLE_ERROR_REPORTING 1
> +    ''}

i'll have to recheck this later, the app bundle seems broken (adding this to block merging for now)
