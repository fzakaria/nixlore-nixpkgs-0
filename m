From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onedump: init at 1.10.0
Date: Sun, 01 Mar 2026 03:43:34 +0000
Message-ID: <450085.rc2868340333@nixpkgs.nixlore.dev>
In-Reply-To: <450085.patch.d118e7aa63eb@nixpkgs.nixlore.dev>
References: <450085@nixpkgs.nixlore.dev> <450085.patch.d118e7aa63eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450085#discussion_r2868340333
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onedump/package.nix b/pkgs/by-name/on/onedump/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  # Tests require external binaries like mysqlbinlog and running database instances
> +  doCheck = false;
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X=main.version=${version}"
> +  ];

`-s` implies `-w` http://tip.golang.org/doc/go1.22#linker
```suggestion
  ldflags = [
    "-s"
    "-X=main.version=${finalAttrs.version}"
  ];
```
