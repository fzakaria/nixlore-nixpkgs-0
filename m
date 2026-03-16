From: "solonovamax" <solonovamax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] depthai-core: init at 3.5.0
Date: Mon, 16 Mar 2026 05:21:15 +0000
Message-ID: <500215.rc2938222381@nixpkgs.nixlore.dev>
In-Reply-To: <500215.patch.876fedc7ccbe@nixpkgs.nixlore.dev>
References: <500215@nixpkgs.nixlore.dev> <500215.patch.876fedc7ccbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500215#discussion_r2938222381
X-GitHub-Login: solonovamax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/depthai-core/package.nix b/pkgs/by-name/de/depthai-core/package.nix
> @@ -0,0 +1,171 @@
> [...]
> +    zlib
> +  ]
> +  ++ lib.optional opencvSupport (
> +    opencv4.override {
> +      enableGtk2 = true;
> +      enableGtk3 = true;
> +    }
> +  );

is there a reason these dependencies were included in phodina's PR but not this one?
- foxglove (ws-protocol)
- xtl
- nanorpc
- mcap

those last two seem like they're necessary, and neither of them are packaged currently, so they're definitely not transitive deps.
