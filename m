From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission_4: build web UI from source
Date: Thu, 26 Nov 2026 00:21:32 +0000
Message-ID: <593345.rc4702466129@nixpkgs.nixlore.dev>
In-Reply-To: <593345.rc4702337469@nixpkgs.nixlore.dev>
References: <593345@nixpkgs.nixlore.dev> <593345.rc4702337469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593345#discussion_r4702466129
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/transmission_4/package.nix b/pkgs/by-name/tr/transmission_4/package.nix
> @@ -214,6 +236,13 @@ stdenv.mkDerivation (finalAttrs: {
>        makeWrapper $out/Applications/Transmission.app/Contents/MacOS/Transmission $out/bin/transmission-mac
>      '';
>  
> +  passthru.updateScript = nix-update-script {
> +    extraArgs = [
> +      "--subpackage"

I think what the doc means is that if `web` is a variable inside `let ... in` then you have to expose it on the derivation as an attribute, which is achieved with `passthru`. But in this case, it's already an attribute on the derivation, so it works as is.

We can move to `let ... in` and mimic the upstream example, if that seems cleaner.
