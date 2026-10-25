From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renpy: use cacert bundle instead of vendored CA file
Date: Sun, 25 Oct 2026 08:23:22 +0000
Message-ID: <578587.rc4370162533@nixpkgs.nixlore.dev>
In-Reply-To: <578587.rc4370145858@nixpkgs.nixlore.dev>
References: <578587@nixpkgs.nixlore.dev> <578587.rc4370145858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578587#discussion_r4370162533
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/renpy/package.nix b/pkgs/by-name/re/renpy/package.nix
> @@ -228,6 +229,13 @@ stdenv.mkDerivation (finalAttrs: {
>      runHook postInstall
>    '';
>  
> +  # remove this when https://github.com/renpy/renpy/issues/7466 is resolved

Keeping this fixup has two downsides: (1) having cacerts in the closure makes renpy get more rebuilds; (2) maintaining the patch requires some work, e.g., changing the path when python is updated.
