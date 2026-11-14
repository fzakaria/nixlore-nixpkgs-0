From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rxvt-unicode: fix themed cursors on Linux
Date: Sat, 14 Nov 2026 12:15:45 +0000
Message-ID: <587689.rc4573467184@nixpkgs.nixlore.dev>
In-Reply-To: <587689.rc4572933657@nixpkgs.nixlore.dev>
References: <587689@nixpkgs.nixlore.dev> <587689.rc4572933657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587689#discussion_r4573467184
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rx/rxvt-unicode-unwrapped/package.nix b/pkgs/by-name/rx/rxvt-unicode-unwrapped/package.nix
> @@ -163,6 +164,15 @@ stdenv.mkDerivation {
>      cp -r ${desktopItem}/share/applications/ $out/share/
>    '';
>  
> +  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''

I used the same approach we also have in `pkgs/applications/editors/emacs/make-emacs.nix`. `python-kitty` also seems to use this technique. Maybe we can merge this PR as-is first, because it fixes a real existing issue, and then unify the other occasions to use a wrapper script instead in a second PR?
