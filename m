From: "tempergate" <tempergate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] far2l: update dependencies
Date: Fri, 14 Aug 2026 20:57:16 +0000
Message-ID: <543477.rc3787114051@nixpkgs.nixlore.dev>
In-Reply-To: <543477.rc3610993142@nixpkgs.nixlore.dev>
References: <543477@nixpkgs.nixlore.dev> <543477.rc3610993142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543477#discussion_r3787114051
X-GitHub-Login: tempergate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/far2l/package.nix b/pkgs/by-name/fa/far2l/package.nix
> @@ -53,57 +93,125 @@ stdenv.mkDerivation rec {
> [...]
> -    patchShebangs python/src/prebuild.sh
> -    patchShebangs far2l/bootstrap/view.sh
> -  '';
> -
>    cmakeFlags = [
> -    (lib.cmakeBool "TTYX" withTTYX)
> -    (lib.cmakeBool "USEWX" withGUI)
> +    # Basic plugins (always enabled by default, but can be disabled)

> Probably yes, we may just introduce something like `withBuiltinPlugins` to enable or disable all plugins at once. @tempergate WDYT?

it is better to be an option, as plugins could bring a lot of dependencies, that probably not all need them

for example, AWS uses proprietary library, MTP and ADB uses google and mtp libraries, and the same features are not defaulted even in big projects such as Dolphin or Nemo
