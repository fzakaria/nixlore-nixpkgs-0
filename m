From: "CrisAutomata" <CrisAutomata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paper-design: init at 0.5.5
Date: Tue, 25 Aug 2026 17:50:54 +0000
Message-ID: <556116.rc3855709389@nixpkgs.nixlore.dev>
In-Reply-To: <556116.rc3845342701@nixpkgs.nixlore.dev>
References: <556116@nixpkgs.nixlore.dev> <556116.rc3845342701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556116#discussion_r3855709389
X-GitHub-Login: CrisAutomata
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

Hi @HigherOrderLogic, thanks for pointing this out. I looked into it further and found a way to make the URL deterministic. Homebrew handles the same upstream distribution mechanism in a similar way, so I adapted that approach here by using ToDesktop's per-build URL.

`The public URL always redirects to the newest build, whereas the per-build URL points to a specific artifact. Since the build ID isn't derivable from the version, the update script replaces the entire URL when a new build is released.`

Please help me review this if you have time. 😊
