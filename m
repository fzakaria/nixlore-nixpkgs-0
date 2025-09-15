From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apparmor-parser: use full path for `aa-status`
Date: Mon, 15 Sep 2025 18:18:40 +0000
Message-ID: <443208.rc2349772975@nixpkgs.nixlore.dev>
In-Reply-To: <443208.rc2349660652@nixpkgs.nixlore.dev>
References: <443208@nixpkgs.nixlore.dev> <443208.rc2349660652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443208#discussion_r2349772975
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apparmor-parser/package.nix b/pkgs/by-name/ap/apparmor-parser/package.nix
> @@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
>      substituteInPlace rc.apparmor.functions \
>        --replace-fail "/sbin/apparmor_parser" "$out/bin/apparmor_parser" # FIXME
>      substituteInPlace rc.apparmor.functions \
> -      --replace-fail "/usr/sbin/aa-status" '$(which aa-status)'
> +      --replace-fail "/usr/sbin/aa-status" '$(command -v aa-status)'

Good idea.
