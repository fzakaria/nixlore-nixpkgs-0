From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aaaaxy: update to 1.8.34 and add Darwin support
Date: Sat, 21 Nov 2026 16:49:25 +0000
Message-ID: <521773.rc4653759702@nixpkgs.nixlore.dev>
In-Reply-To: <521773.patch.7c4803dd81bc@nixpkgs.nixlore.dev>
References: <521773@nixpkgs.nixlore.dev> <521773.patch.7c4803dd81bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521773#discussion_r4653759702
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aa/aaaaxy/package.nix b/pkgs/by-name/aa/aaaaxy/package.nix
> @@ -66,60 +79,96 @@ buildGoModule (finalAttrs: {
> [...]
> -      --set EBITENGINE_LIBGL     '${lib.getLib libGL}/lib/libGL.so' \
> -      --set EBITENGINE_LIBGLESv2 '${lib.getLib libGL}/lib/libGLESv2.so'
> -
> -    install -Dm755 'scripts/run-timedemo.sh' -t "$testing_infra/scripts/"
> -    install -Dm755 'scripts/regression-test-demo.sh' -t "$testing_infra/scripts/"
> -    install -Dm644 'assets/demos/benchmark.dem' -t "$testing_infra/assets/demos/"
> +    install -Dm755 aaaaxy -t "$out/bin/"
> +    install -Dm644 aaaaxy.desktop -t "$out/share/applications/"

minor: .desktop and metainfo are also installed on darwin, even though we don't need them.
