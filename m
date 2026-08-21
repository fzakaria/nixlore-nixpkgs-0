From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zrythm: update meta attributes
Date: Fri, 21 Aug 2026 18:06:02 +0000
Message-ID: <554684.rc3832556797@nixpkgs.nixlore.dev>
In-Reply-To: <554684.rc3831308473@nixpkgs.nixlore.dev>
References: <554684@nixpkgs.nixlore.dev> <554684.rc3831308473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554684#discussion_r3832556797
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zr/zrythm/package.nix b/pkgs/by-name/zr/zrythm/package.nix
> @@ -217,5 +217,7 @@ stdenv.mkDerivation (finalAttrs: {
>      platforms = lib.platforms.unix;
>      broken = stdenv.hostPlatform.isDarwin;
>      license = lib.licenses.agpl3Plus;
> +    mainProgram = "zrythm";
> +    sourceProvenance = with lib.sourceTypes; [ fromSource ];

Have to disagree here, there's tons of such packages in the tree with just single `fromSource` entry.

The maintainer has determined and tagged it explicitly as such, that it is only `fromSource`, compared to a missing `sourceProvenance` which is a lot more ambiguous, it could either be considered the default i.e. `fromSource` OR it could be that no one has looked at it thoroughly to determine the `sourceProvenance` truly is.

I think it similar to specifying the "platform" attribute. So I don't think this hidden default should be encouraged.
