From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linphonePackages.linphone-desktop-bin: init at 6.1.2
Date: Fri, 06 Feb 2026 11:26:17 +0000
Message-ID: <487595.rc2773670561@nixpkgs.nixlore.dev>
In-Reply-To: <487595.r3762539204@nixpkgs.nixlore.dev>
References: <487595@nixpkgs.nixlore.dev> <487595.r3762539204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487595#discussion_r2773670561
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linphone-bin/package.nix b/pkgs/by-name/li/linphone-bin/package.nix
> @@ -0,0 +1,40 @@
> +{
> +  lib,
> +  appimageTools,
> +  fetchurl,
> +}:
> +
> +appimageTools.wrapType2 rec {

Personally I prefer using `let ... in` instead of `rec`, as is recommended by the [official docs](https://nix.dev/guides/best-practices.html#recursive-attribute-set-rec), and then just do `inherit version;` in the main attrset. Though I also wouldn't lose any sleep over merging this as-is.
