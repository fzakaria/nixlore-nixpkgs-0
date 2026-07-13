From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opentrack: 2026.1.0-unstable-2026-06-18 -> 2026.1.0-unstable-2026-07-09, add macOS support
Date: Mon, 13 Jul 2026 21:59:45 +0000
Message-ID: <540739.rc3574442392@nixpkgs.nixlore.dev>
In-Reply-To: <540739.patch.56ea501f3bae@nixpkgs.nixlore.dev>
References: <540739@nixpkgs.nixlore.dev> <540739.patch.56ea501f3bae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540739#discussion_r3574442392
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opentrack/package.nix b/pkgs/by-name/op/opentrack/package.nix
> @@ -62,40 +70,88 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      mkdir -p $out/Applications
> +      mv $out/opentrack.app $out/Applications/
> +
> +      chmod -R +w "$out/Applications/opentrack.app"
> +
> +      # use upstream Info.plist for correct permissions etc.
> +      cp "../macosx/Info.plist" "$out/Applications/opentrack.app/Contents/"
> +      sed -i -e "s#@OPENTRACK-VERSION@#${finalAttrs.version}#g" "$out/Applications/opentrack.app/Contents/Info.plist"

please use substituteInPlace instead of sed
