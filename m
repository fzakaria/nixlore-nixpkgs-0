From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arandr: don't leak xrandr
Date: Sun, 19 Jul 2026 17:15:46 +0000
Message-ID: <543498.rc3611001548@nixpkgs.nixlore.dev>
In-Reply-To: <543498.rc3610578302@nixpkgs.nixlore.dev>
References: <543498@nixpkgs.nixlore.dev> <543498.rc3610578302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543498#discussion_r3611001548
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arandr/package.nix b/pkgs/by-name/ar/arandr/package.nix
> @@ -75,6 +71,7 @@ buildPythonApplication (finalAttrs: {
>  
>    preFixup = ''
>      makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
> +    makeWrapperArgs+=(--prefix PATH : ${lib.makeBinPath [ xrandr ]})

OK, I figured since `gappsWrapperArgs` was already here I'd add it here. If I move just the PATH update to the derivation, it seems it overrides the makeWrapperArgs set in preFixup (?), so I moved them both.
