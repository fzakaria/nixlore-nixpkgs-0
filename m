From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aztfexport: init at 0.18.0
Date: Thu, 22 Jan 2026 10:52:48 +0000
Message-ID: <477376.rc2716373700@nixpkgs.nixlore.dev>
In-Reply-To: <477376.patch.debfea145cc0@nixpkgs.nixlore.dev>
References: <477376@nixpkgs.nixlore.dev> <477376.patch.debfea145cc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477376#discussion_r2716373700
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/aztfexport/package.nix b/pkgs/by-name/az/aztfexport/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    repo = "aztfexport";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-j6WdQvbxmHOMEfCvnFDxr9ZNOZg0BIOC6u1nw+n3hA0=";
> +  };
> +
> +  vendorHash = "sha256-qb4/sUjtfw/USITTLSuB2fXWR2mAuAcvbawrNA/ilRo=";
> +
> +  ldflags = [ "-X main.version=${finalAttrs.version}" ];

```suggestion
  ldflags = [
    "-s"
    "-X main.version=${finalAttrs.version}"
  ];
```
Usually, we tend to disable symbol table generation: https://tip.golang.org/doc/go1.22#linker
