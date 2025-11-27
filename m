From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {grafana,yarn-berry_{3,4}-fetcher}: Fix cross
Date: Thu, 27 Nov 2025 17:31:01 +0000
Message-ID: <465092.rc2569616703@nixpkgs.nixlore.dev>
In-Reply-To: <465092.patch.756865d780f3@nixpkgs.nixlore.dev>
References: <465092@nixpkgs.nixlore.dev> <465092.patch.756865d780f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465092#discussion_r2569616703
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/grafana/default.nix b/pkgs/servers/monitoring/grafana/default.nix
> @@ -99,9 +104,16 @@ buildGoModule (finalAttrs: {
> [...]
> +    # ```
> +    # go-1.25.4/share/go/pkg/tool/linux_amd64/link: running aarch64-unknown-linux-gnu-gcc failed: exit status 1
> +    # aarch64-unknown-linux-gnu-gcc -m64 -s -o $WORK/b001/exe/gen -rdynamic /build/go-link-507658645/go.o
> +    # aarch64-unknown-linux-gnu-gcc: error: unrecognized command-line option '-m64'
> +    # ```
> +    # Above log is due to https://github.com/golang/go/blob/b194f5d24a71e34f147c90e4351d80ac75be55de/src/cmd/cgo/gcc.go#L1763
> +    CC=$CC_FOR_BUILD LD=$CC_FOR_BUILD GOARCH= CGO_ENABLED=0 go generate ./kinds/gen.go
> +    CC=$CC_FOR_BUILD LD=$LD_FOR_BUILD GOARCH= CGO_ENABLED=0 go generate ./public/app/plugins/gen.go

I tested and the CGO_ENABLED=0 is not required and gets rid of a warning
It was added in 78b312a
This whole issue may have happened because go isn't respecting CGO_ENABLED=0 fully anymore
