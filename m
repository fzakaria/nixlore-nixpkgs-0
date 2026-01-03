From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qoi: 0-unstable-2023-08-10 -> 0-unstable-2025-11-13, modernize
Date: Sat, 03 Jan 2026 15:10:17 +0000
Message-ID: <476559.rc2658969184@nixpkgs.nixlore.dev>
In-Reply-To: <476559.patch.4e6ae7a1ab10@nixpkgs.nixlore.dev>
References: <476559@nixpkgs.nixlore.dev> <476559.patch.4e6ae7a1ab10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476559#discussion_r2658969184
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qo/qoi/package.nix b/pkgs/by-name/qo/qoi/package.nix
> @@ -1,49 +1,52 @@
> [...]
> -    mkdir -p ${placeholder "out"}/bin
> -    install qoiconv ${placeholder "out"}/bin
> -
> -    # The actual single-header implementation. Nothing to compile, just install.
> -    mkdir -p ${placeholder "dev"}/include/
> -    install qoi.h ${placeholder "dev"}/include
> +  makeFlags = [
> +    "CFLAGS=-I${stb}/include/stb"

```suggestion
    "CFLAGS=-I${lib.getDev stb}/include/stb"
```
