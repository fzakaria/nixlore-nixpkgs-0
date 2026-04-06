From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexa: init at 0.2.73
Date: Mon, 06 Apr 2026 16:42:34 +0000
Message-ID: <504922.rc3040514332@nixpkgs.nixlore.dev>
In-Reply-To: <504922.patch.69175ad7ff06@nixpkgs.nixlore.dev>
References: <504922@nixpkgs.nixlore.dev> <504922.patch.69175ad7ff06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504922#discussion_r3040514332
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexa/package.nix b/pkgs/by-name/ne/nexa/package.nix
> @@ -0,0 +1,218 @@
> [...]
> +        x86_64-linux = "sha256-bvULCeGXNd8Alu7V32M5Me23Rh6of6L7hdPYrkOlxB0=";
> +        aarch64-linux = "sha256-KaHNmq776FtE4tF8jROV43QIyUNaYz/V1kkgMwwjcBo=";
> +        aarch64-darwin = "sha256-QVh5HutaB/BfCYRgwXdtMVWtDcYzfL9N9qW2GhcK2aY=";
> +      }
> +      .${stdenv.hostPlatform.system};
> +  };
> +in
> +(buildGoModule.override { go = go_1_25; }) (finalAttrs: {

Overriding go like this is a really a bad pattern. Use buildGo125Module if really necessary but I do not think that go 1.26 should be a big problem normally.
