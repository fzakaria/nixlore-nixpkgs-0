From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl-impersonate-ff: drop
Date: Mon, 03 Nov 2025 03:07:33 +0000
Message-ID: <457684.rc2485208703@nixpkgs.nixlore.dev>
In-Reply-To: <457684.patch.b6004c3657d7@nixpkgs.nixlore.dev>
References: <457684@nixpkgs.nixlore.dev> <457684.patch.b6004c3657d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457684#discussion_r2485208703
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/curl-impersonate/package.nix b/pkgs/by-name/cu/curl-impersonate/package.nix
> @@ -1,25 +1,205 @@
> [...]
> +        src = passthru.boringssl-source;
> +        vendorHash = "sha256-HepiJhj7OsV7iQHlM2yi5BITyAM04QqWRX28Rj7sRKk=";
> +
> +        nativeBuildInputs = [ unzip ];
> +
> +        proxyVendor = true;
> +      }).goModules;
> +  };

A few `passthru`s here are missing from the original package, more specifically `src` and `tests`, which breaks `nixosTests.curl-impersonate`
