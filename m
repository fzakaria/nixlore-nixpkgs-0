From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] php86: init at 8.6.0RC3
Date: Tue, 06 Oct 2026 19:03:17 +0000
Message-ID: <570303.rc4199350391@nixpkgs.nixlore.dev>
In-Reply-To: <570303.patch.088f0f3798b0@nixpkgs.nixlore.dev>
References: <570303@nixpkgs.nixlore.dev> <570303.patch.088f0f3798b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570303#discussion_r4199350391
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -701,10 +701,17 @@ lib.makeScope pkgs.newScope (
> [...]
> -              buildInputs = [ libsodium ];
> -            }
> +            (
> +              {
> +                name = "sodium";
> +                buildInputs = [ libsodium ];
> +              }
> +              // lib.optionalAttrs (lib.versionAtLeast php.version "8.6") {

This should be fixed with RC3
