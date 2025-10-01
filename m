From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runapp: init at 0.4.1
Date: Wed, 01 Oct 2025 15:11:31 +0000
Message-ID: <447721.rc2394967064@nixpkgs.nixlore.dev>
In-Reply-To: <447721.patch.605d67bc9d61@nixpkgs.nixlore.dev>
References: <447721@nixpkgs.nixlore.dev> <447721.patch.605d67bc9d61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447721#discussion_r2394967064
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/runapp/package.nix b/pkgs/by-name/ru/runapp/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  };
> +
> +  strictDeps = true;
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ systemd ];
> +
> +  postPatch = ''
> +    substituteInPlace Makefile --replace-warn "-march=native" ""

Better to know when this could stop working or needs to be removed.
```suggestion
    substituteInPlace Makefile --replace-fail "-march=native" ""
```
