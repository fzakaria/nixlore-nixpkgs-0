From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.05] polkit-stdin-agent: init at 0.3.0
Date: Sun, 31 May 2026 08:21:31 +0000
Message-ID: <526235.rc3329918685@nixpkgs.nixlore.dev>
In-Reply-To: <526235.patch.03f93f585532@nixpkgs.nixlore.dev>
References: <526235@nixpkgs.nixlore.dev> <526235.patch.03f93f585532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526235#discussion_r3329918685
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polkit-stdin-agent/package.nix b/pkgs/by-name/po/polkit-stdin-agent/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  cargoHash = "sha256-Eb/7ejVmtG5FNSh66gZO3337KCPNi+xtYVC5qyFKJzg=";
> +
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +    tests = { inherit (nixosTests) nixos-rebuild-target-host; };

I wonder if we should leave this out for the backport, since it's not actually testing this package without the other changes from the bigger nixos-rebuild PR.

OTOH, the test does exist and should succeed, so it's also relatively harmless, and leaving it in keeps the expression the same on both branches.

I'm leaning towards removing it because it can give a false impression that the package is working correctly if that test succeeds, but I don't feel very strongly about it either.
