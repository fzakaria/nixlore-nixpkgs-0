From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jotdown: fix missing binary
Date: Thu, 04 Jun 2026 12:39:11 +0000
Message-ID: <517353.rc3356021230@nixpkgs.nixlore.dev>
In-Reply-To: <517353.patch.957cb8c0e608@nixpkgs.nixlore.dev>
References: <517353@nixpkgs.nixlore.dev> <517353.patch.957cb8c0e608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517353#discussion_r3356021230
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jo/jotdown/package.nix b/pkgs/by-name/jo/jotdown/package.nix
> @@ -16,6 +16,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    };
>  
>    cargoHash = "sha256-yuzjyP1iy6pgUJev1dJPjU85A3W5n7G2B+Pa1R47KiQ=";
> +  buildFeatures = [ "cli" ];
> +
> +  # smoke test to verify binary exists

It's more idiomatic to use `versionCheckHook` for that
