From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] justx: init at 0.5.2
Date: Sun, 15 Mar 2026 23:00:17 +0000
Message-ID: <500202.rc2937490667@nixpkgs.nixlore.dev>
In-Reply-To: <500202.patch.ede39efd7785@nixpkgs.nixlore.dev>
References: <500202@nixpkgs.nixlore.dev> <500202.patch.ede39efd7785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500202#discussion_r2937490667
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/justx/package.nix b/pkgs/by-name/ju/justx/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    hash = "sha256-H526APmYobuPmN/mq0/ma0VNgwMuFUZRsodhtB2D2Jo=";
> +  };
> +
> +  # TODO: remove once version in nixpkgs matches version constraint
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail "rich>=14.3.3" "rich==${python3Packages.rich.version}"
> +  '';

It seems that you also need to relax `textual`:
- textual>=8.1.1 not satisfied by version 8.0.2

Lets use the `pythonRelaxDeps` for that:
```suggestion
  pythonRelaxDeps = [
    "rich"
    "textual"
  ];
```

This happen quite often with theses packages so i recommend just keeping it tbh
