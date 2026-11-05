From: "fdeitylink" <fdeitylink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discord: fix update blocking on Darwin
Date: Thu, 05 Nov 2026 02:58:23 +0000
Message-ID: <583412.rc4476118919@nixpkgs.nixlore.dev>
In-Reply-To: <583412.patch.81dc1852b7ef@nixpkgs.nixlore.dev>
References: <583412@nixpkgs.nixlore.dev> <583412.patch.81dc1852b7ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583412#discussion_r4476118919
X-GitHub-Login: fdeitylink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/discord/package.nix b/pkgs/by-name/di/discord/package.nix
> @@ -90,17 +92,67 @@ let
> [...]
> +        mkdir -p "$out/distributions/app/manifests"
> +        echo ${
> +          lib.escapeShellArg (
> +            builtins.toJSON (
> +              manifest source.distro
> +              // {
> +                modules = builtins.mapAttrs moduleManifest source.modules;
> +                required_modules = builtins.attrNames source.modules;

Could also add the actual required modules list to `sources.json` and reuse that. From testing, an empty list will work as well.
