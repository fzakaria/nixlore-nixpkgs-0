From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] init: herdr-desktop at 0.1.9
Date: Fri, 30 Oct 2026 12:20:58 +0000
Message-ID: <580925.rc4423536625@nixpkgs.nixlore.dev>
In-Reply-To: <580925.patch.97bc730ccfae@nixpkgs.nixlore.dev>
References: <580925@nixpkgs.nixlore.dev> <580925.patch.97bc730ccfae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580925#discussion_r4423536625
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/herdr-desktop/package.nix b/pkgs/by-name/he/herdr-desktop/package.nix
> @@ -0,0 +1,144 @@
> [...]
> +  cargoHash = "sha256-NOLcdtc9zLojjkEwGbjiTGTxDhX9w42hWtNrrE3kID4=";
> +
> +  zigDeps = zig_0_16.fetchDeps {
> +    inherit (finalAttrs) pname version;
> +    src = "${finalAttrs.src}/vendor/ghostty";
> +    fetchAll = true;
> +    hash = "sha256-G9xbZ/pyQTDIfzG0h++i70a45zpwyYpZMBZfAnoOQw0=";
> +  };

Both packages use the same `zigDeps` hash, so `vendor/ghostty` seems to be pinned to the same commit in both repos. If that is expected to stay shared, `zigDeps = herdr-core.zigDeps;` in `herdr-desktop` would keep a single hash to maintain and make `--custom-dep zigDeps` unnecessary on the desktop side. If the pins may drift apart, separate hashes are fine.
