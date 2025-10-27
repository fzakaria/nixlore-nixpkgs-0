From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Packaged SGLauncher and SGNotes from SGDE project(second try reforking the repo)
Date: Mon, 27 Oct 2025 15:31:51 +0000
Message-ID: <456028.rc2466135712@nixpkgs.nixlore.dev>
In-Reply-To: <456028.patch.45bccd7ab5f9@nixpkgs.nixlore.dev>
References: <456028@nixpkgs.nixlore.dev> <456028.patch.45bccd7ab5f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456028#discussion_r2466135712
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sg/sglauncher/package.nix b/pkgs/by-name/sg/sglauncher/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  nativeBuildInputs = [ pkgs.pkg-config ];
> +  buildInputs = [ pkgs.gtk3 ];
> +
> +  buildPhase = ''
> +    cd src
> +    ${pkgs.gnumake}/bin/make sglauncher SHELL=${pkgs.bash}/bin/bash
> +  '';

`cd` must be replaced by this:
```suggestion
  sourceRoot = "${finalAttrs.src.name}/src";
```
and the second line is already the exact default `buildPhase`
