From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl-impersonate-ff: drop
Date: Mon, 03 Nov 2025 13:58:00 +0000
Message-ID: <457684.rc2486581833@nixpkgs.nixlore.dev>
In-Reply-To: <457684.rc2485208703@nixpkgs.nixlore.dev>
References: <457684@nixpkgs.nixlore.dev> <457684.rc2485208703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457684#discussion_r2486581833
X-GitHub-Login: samestep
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

Hmm... @GGG-KILLER I added those just now but it doesn't seem to have fixed it; this still fails for me:

```sh
nix-build -A nixosTests.curl-impersonate
```
