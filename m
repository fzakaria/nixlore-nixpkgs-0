From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python313Packages.pandoc: init at 2.4
Date: Sun, 17 Aug 2025 12:45:59 +0000
Message-ID: <434200.rc2280866189@nixpkgs.nixlore.dev>
In-Reply-To: <434200.patch.5e2907d37cf0@nixpkgs.nixlore.dev>
References: <434200@nixpkgs.nixlore.dev> <434200.patch.5e2907d37cf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434200#discussion_r2280866189
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/emojis/default.nix b/pkgs/development/python-modules/emojis/default.nix
> @@ -41,7 +34,7 @@ buildPythonPackage {
>    meta = {
>      description = "Convert emoji names to emoji characters";
>      homepage = "https://github.com/alexandrevicenzi/emojis";
> -    changelog = "https://github.com/alexandrevicenzi/emojis/releases/tag/v${version}";
> +    changelog = "https://github.com/alexandrevicenzi/emojis/releases/tag/${src.tag}";

I don't think we should be having the changelog depend on the `version` (even if there's not the risk of `.overrideAttrs` breaking things like there is with `finalAttrs`), but I _really_ don't think we should be having it depend on `src`.

https://github.com/NixOS/nixpkgs/issues/336454
