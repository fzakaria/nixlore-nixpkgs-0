From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbittorrent-exporter: init at 1.12.1
Date: Mon, 29 Sep 2025 09:10:02 +0000
Message-ID: <440033.rc2387240307@nixpkgs.nixlore.dev>
In-Reply-To: <440033.r3278671073@nixpkgs.nixlore.dev>
References: <440033@nixpkgs.nixlore.dev> <440033.r3278671073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440033#discussion_r2387240307
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qb/qbittorrent-exporter/package.nix b/pkgs/by-name/qb/qbittorrent-exporter/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  };
> +  sourceRoot = "${src.name}/src";
> +
> +  vendorHash = "sha256-21/L4etH/xi3q69FCsYxAKui4PhPN1c+vZt3ZNnI0+8=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"

-w is already implied by -s: https://pkg.go.dev/cmd/link. Additionally we should pass the -X flag: https://github.com/martabal/qbittorrent-exporter/blob/8c9e4e101e6c125327e0f13d2235b51ccabf624e/Dockerfile#L10
