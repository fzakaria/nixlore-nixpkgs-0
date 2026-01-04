From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librelane: init at 3.0.0.dev47-unstable-2026-01-16
Date: Sun, 04 Jan 2026 10:39:55 +0000
Message-ID: <471712.rc2659570179@nixpkgs.nixlore.dev>
In-Reply-To: <471712.rc2659535738@nixpkgs.nixlore.dev>
References: <471712@nixpkgs.nixlore.dev> <471712.rc2659535738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471712#discussion_r2659570179
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librelane/package.nix b/pkgs/by-name/li/librelane/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +    site_packages=$out/${python3Packages.python.sitePackages}
> +    cp -r $src/librelane/scripts $site_packages/librelane/
> +    cp -r $src/librelane/examples $site_packages/librelane/
> +  '';
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/librelane \
> +      --set PYTHONPATH "$PYTHONPATH" \

> The way I handle it upstream is by essentially replicating "withPackages" for the Yosys and OpenROAD binaries to ensure they get their own site-packages with version-appropriate click and pyyaml.
> 
> For Yosys, this could be very easily handled by switching to Pyosys if #23676 weren't somehow still a thing.

Can we merge as is and fix this later?
