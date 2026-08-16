From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pebble: backport mutex lock fix
Date: Sun, 16 Aug 2026 21:37:08 +0000
Message-ID: <552776.rc3792877862@nixpkgs.nixlore.dev>
In-Reply-To: <552776.rc3792854031@nixpkgs.nixlore.dev>
References: <552776@nixpkgs.nixlore.dev> <552776.rc3792854031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552776#discussion_r3792877862
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pebble/default.nix b/pkgs/development/python-modules/pebble/default.nix
> @@ -19,6 +20,15 @@ buildPythonPackage (finalAttrs: {
>      hash = "sha256-B2TFhBA0TgN+maqH+eELR2tdGUoPq1t31t2NM+K22vQ=";
>    };
>  
> +  patches = [
> +    # Fix cvise regression: https://github.com/noxdafox/pebble/issues/164
> +    (fetchpatch {
> +      name = "fix-muxex.patch";

Applied. Thank you!
