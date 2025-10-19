From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] helix-health: init at 1.0.3
Date: Sun, 19 Oct 2025 08:05:05 +0000
Message-ID: <453245.rc2442896298@nixpkgs.nixlore.dev>
In-Reply-To: <453245.patch.073b8f189edd@nixpkgs.nixlore.dev>
References: <453245@nixpkgs.nixlore.dev> <453245.patch.073b8f189edd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453245#discussion_r2442896298
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/helix-health/package.nix b/pkgs/by-name/he/helix-health/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-BStOOu6GxqKToSA9cEyIzJdgK2T7PPhfReuacFnh2fU=";
> +
> +  # Temporarily patch go.mod to work with available Go version
> +  postPatch = ''
> +    substituteInPlace go.mod \
> +      --replace "go 1.25.2" "go 1.25.1"

```suggestion
      --replace "go 1.25.2" "go ${go.version}"
```
