From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] various: fix builds and unbreak on darwin
Date: Sun, 01 Nov 2026 20:21:43 +0000
Message-ID: <581583.rc4437193144@nixpkgs.nixlore.dev>
In-Reply-To: <581583.rc4436754334@nixpkgs.nixlore.dev>
References: <581583@nixpkgs.nixlore.dev> <581583.rc4436754334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581583#discussion_r4437193144
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bic/package.nix b/pkgs/by-name/bi/bic/package.nix
> @@ -58,7 +58,5 @@ stdenv.mkDerivation {
>      homepage = "https://github.com/hexagonal-sun/bic";
>      platforms = lib.platforms.unix;
>      maintainers = with lib.maintainers; [ hexagonal-sun ];
> -    # never built on aarch64-darwin since first introduction in nixpkgs
> -    broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64;

Not so sure Hydra isn't a deciding factor, it usually indicates there is a serious problem. The package may return to build later silently, but that doesn't change the fact that some packages are introduced and never build correctly. I'd review each case instead of throwing broken darwin builds into the Hydra again.
