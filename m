From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mop: 1.0.0 -> 0-unstable-2025-12-20
Date: Sun, 28 Dec 2025 08:53:32 +0000
Message-ID: <472797.rc2649568294@nixpkgs.nixlore.dev>
In-Reply-To: <472797.patch.b4c8350fb327@nixpkgs.nixlore.dev>
References: <472797@nixpkgs.nixlore.dev> <472797.patch.b4c8350fb327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472797#discussion_r2649568294
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mop/package.nix b/pkgs/by-name/mo/mop/package.nix
> @@ -4,25 +4,25 @@
> [...]
> -    for i in *.go **/*.go; do
> -        substituteInPlace $i --replace michaeldv/termbox-go nsf/termbox-go
> -    done
> -    substituteInPlace Makefile --replace mop/cmd mop/mop
> -    mv cmd mop
> +  postPatch = ''
> +    # unsafe.Slice requires go1.17 or later
> +    substituteInPlace go.mod --replace-fail 'go 1.15' 'go 1.17'

Was this fixing a build error? It builds and seemingly runs well without it.
```suggestion
```
