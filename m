From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paper-design: init at 0.5.5
Date: Mon, 24 Aug 2026 16:17:57 +0000
Message-ID: <556116.rc3845342701@nixpkgs.nixlore.dev>
In-Reply-To: <556116.patch.988ba42053e4@nixpkgs.nixlore.dev>
References: <556116@nixpkgs.nixlore.dev> <556116.patch.988ba42053e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556116#discussion_r3845342701
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/paper-design/package.nix b/pkgs/by-name/pa/paper-design/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +  pname = "paper-design";
> +  version = "0.5.5";
> +
> +  # Upstream always serves the latest build from this fixed URL, but the
> +  # version is still exposed in the Content-Disposition filename, so
> +  # passthru.updateScript below can discover and bump it automatically.
> +  src = fetchurl {
> +    url = "https://download.paper.design/linux/appImage";

This URL is not deterministic and would break in subsequent build.
