From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] togo: init at 1.1.0
Date: Sun, 01 Mar 2026 02:28:32 +0000
Message-ID: <433911.rc2868235601@nixpkgs.nixlore.dev>
In-Reply-To: <433911.patch.94824f6c52f3@nixpkgs.nixlore.dev>
References: <433911@nixpkgs.nixlore.dev> <433911.patch.94824f6c52f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433911#discussion_r2868235601
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/togo/package.nix b/pkgs/by-name/to/togo/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  ldflags = with finalAttrs; [
> +    "-s"
> +    "-w"
> +    "-X=main.version=${version}"
> +    "-X=main.commit=${src.tag}"
> +    "-X=main.date=1970-01-01T00:00:00Z"
> +  ];

-s implies -w http://tip.golang.org/doc/go1.22#linker

```suggestion
  ldflags = [
    "-s"
    "-X=main.version=${finalAttrs.version}"
    "-X=main.commit=${finalAttrs.src.tag}"
    "-X=main.date=1970-01-01T00:00:00Z"
  ];
```
