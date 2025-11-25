From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] piko: init at 0.10.0
Date: Tue, 25 Nov 2025 17:09:37 +0000
Message-ID: <460880.rc2560793044@nixpkgs.nixlore.dev>
In-Reply-To: <460880.patch.5d1508cf5b41@nixpkgs.nixlore.dev>
References: <460880@nixpkgs.nixlore.dev> <460880.patch.5d1508cf5b41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460880#discussion_r2560793044
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/piko/package.nix b/pkgs/by-name/pi/piko/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +    owner = "andydunstall";
> +    repo = "piko";
> +    tag = "v${version}";
> +    hash = "sha256-2fQQNVUnQVhDHVJwpLs/1Is9N9paq9izvrlrFVzRgfk=";
> +  };
> +
> +  vendorHash = "sha256-pkUVp9O8VrfRmZtWDgFj/hqlqQsfEhnPPe6Hi92d3eU=";
> +

Go folks tend to insert the package version (displayed in `piko --version`) with ldflags, so let's do this here too
```suggestion
  ldflags = [
    "-X github.com/andydunstall/piko/pkg/build.Version=${version}"
  ];
```
https://github.com/andydunstall/piko/blob/4a5649a5809b38b81a31bf5a91d3d5ce78125350/Makefile#L10
