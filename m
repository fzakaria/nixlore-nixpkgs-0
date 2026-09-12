From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vikunja-desktop: fix desktop file and actually install it
Date: Sat, 12 Sep 2026 15:50:19 +0000
Message-ID: <560054.rc3996732457@nixpkgs.nixlore.dev>
In-Reply-To: <560054.rc3993469302@nixpkgs.nixlore.dev>
References: <560054@nixpkgs.nixlore.dev> <560054.rc3993469302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560054#discussion_r3996732457
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vikunja-desktop/package.nix b/pkgs/by-name/vi/vikunja-desktop/package.nix
> @@ -50,6 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    nativeBuildInputs = [
>      makeWrapper
> +    copyDesktopItems

That is an interesting question. I looked into this and as far as I can see the `copyDesktopItems` setup hook itself does not include logic to only run on Linux. Some but not all packages have `copyDesktopItems` (or the `desktopItems` list itself) behind a `stdenv.hostPlatform.isLinux` check, so it's a little inconsistent.
Overall though I think adding a check here is a good idea, so I've changed it.
