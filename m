From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alt-tab-macos: build from source
Date: Tue, 07 Apr 2026 02:42:41 +0000
Message-ID: <505715.rc3042610289@nixpkgs.nixlore.dev>
In-Reply-To: <505715.patch.e5bd7c436c88@nixpkgs.nixlore.dev>
References: <505715@nixpkgs.nixlore.dev> <505715.patch.e5bd7c436c88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505715#discussion_r3042610289
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alt-tab-macos/package.nix b/pkgs/by-name/al/alt-tab-macos/package.nix
> @@ -1,29 +1,332 @@
> [...]
> -  unzip,
>  }:
>  
> -stdenvNoCC.mkDerivation (finalAttrs: {
> +let
> +  inherit (swiftPackages) stdenv swift;
> +
> +  shortcutRecorderSrc = fetchFromGitHub {

Have you considered defining these extra sources as attributes on the derivation itself? By defining them this way, if I want to override the derivation to change things (e.g. update to newer source) I don't have any way of touching these extra sources. It also looks like these three source derivations are all just referenced from the build/install phases, so making these be attributes on the main derivation turns those interpolations into just env var references.
