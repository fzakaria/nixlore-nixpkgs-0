From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreqos: fix build on aarch64-linux
Date: Sun, 15 Nov 2026 23:04:07 +0000
Message-ID: <588722.rc4580648191@nixpkgs.nixlore.dev>
In-Reply-To: <588722.rc4580640091@nixpkgs.nixlore.dev>
References: <588722@nixpkgs.nixlore.dev> <588722.rc4580640091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588722#discussion_r4580648191
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libreqos/package.nix b/pkgs/by-name/li/libreqos/package.nix
> @@ -100,6 +100,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      # link system libbpf
>      substituteInPlace lqos_sys/Cargo.toml \
>        --replace-fail 'libbpf-sys = "1"' 'libbpf-sys = { version = "1", default-features = false }'
> +
> +    substituteInPlace lqos_sys/src/bpf/lqos_kern.c \

I'll open 2 prs upstream for these.
