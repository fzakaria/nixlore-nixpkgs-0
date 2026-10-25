From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renpy: use cacert bundle instead of vendored CA file
Date: Sun, 25 Oct 2026 01:29:57 +0000
Message-ID: <578587.rc4369236790@nixpkgs.nixlore.dev>
In-Reply-To: <578587.patch.779efc9eaad5@nixpkgs.nixlore.dev>
References: <578587@nixpkgs.nixlore.dev> <578587.patch.779efc9eaad5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578587#discussion_r4369236790
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/renpy/package.nix b/pkgs/by-name/re/renpy/package.nix
> @@ -228,6 +229,12 @@ stdenv.mkDerivation (finalAttrs: {
>      runHook postInstall
>    '';
>  
> +  postInstall = lib.optionalString (finalAttrs.passthru.distributedRenpy != null) ''

I would like to use `preFixup` instead. Also, since I opened an [issue](https://github.com/renpy/renpy/issues/7466) on the upstream, we should link it here so that future maintainer can be reminded to remove this fixup when the issue is resolved.
