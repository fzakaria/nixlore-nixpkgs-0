From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flet-client-flutter: 0.80.0 -> 0.85.3
Date: Sun, 19 Jul 2026 16:58:30 +0000
Message-ID: <540737.rc3610975573@nixpkgs.nixlore.dev>
In-Reply-To: <540737.patch.1c78261693c9@nixpkgs.nixlore.dev>
References: <540737@nixpkgs.nixlore.dev> <540737.patch.1c78261693c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540737#discussion_r3610975573
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flet-client-flutter/package.nix b/pkgs/by-name/fl/flet-client-flutter/package.nix
> @@ -66,7 +66,11 @@ flutter338.buildFlutterApplication rec {
>  
>    passthru = {
>      updateScript = _experimental-update-script-combinators.sequence [
> -      (gitUpdater { rev-prefix = "v"; })
> +      (gitUpdater {
> +        rev-prefix = "v";
> +        # Exclude prerelease tags like v0.86.0.dev2 (gitUpdater ranks them "newer").
> +        allowedVersions = "^[0-9.]+$";

Shouldn't the dot be scaped?
