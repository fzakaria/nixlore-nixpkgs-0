From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-licence-detector: 0.8.0 -> 0.9.0
Date: Tue, 22 Jul 2025 22:39:15 +0000
Message-ID: <427450.rc2223956131@nixpkgs.nixlore.dev>
In-Reply-To: <427450.rc2223764236@nixpkgs.nixlore.dev>
References: <427450@nixpkgs.nixlore.dev> <427450.rc2223764236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427450#discussion_r2223956131
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-licence-detector/package.nix b/pkgs/by-name/go/go-licence-detector/package.nix
> @@ -6,16 +6,21 @@
> [...]
> -    hash = "sha256-mytZc5sfYkzvdv53EVnM97fvfOPh+Y06j+aB8bhFv5o=";
> +    hash = "sha256-z2fJsDnDhD/0fF1QEQIKB398TqAsug1Ye5LbGpJWyfE=";
>    };
>  
> -  vendorHash = "sha256-7vIP5pGFH6CbW/cJp+DiRg2jFcLFEBl8dQzUw1ogTTA=";
> +  postPatch = ''
> +    substituteInPlace go.mod \
> +      --replace-fail "go 1.24.5" "go 1.24"

Nope.

Also this isn't that fragile. On an update of go-licence-detector it could become invalid but otherwise it will work forever.
