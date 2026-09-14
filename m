From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crun: add web assembly engines
Date: Mon, 14 Sep 2026 06:28:25 +0000
Message-ID: <562695.rc4002693548@nixpkgs.nixlore.dev>
In-Reply-To: <562695.patch.b609e0d63998@nixpkgs.nixlore.dev>
References: <562695@nixpkgs.nixlore.dev> <562695.patch.b609e0d63998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562695#discussion_r4002693548
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crun/package.nix b/pkgs/by-name/cr/crun/package.nix
> @@ -15,8 +15,16 @@
> [...]
> +  wamr,
> +  wasmedge,
> +  wasmer,
> +  wasmtime,
>    withLibkrun ? lib.meta.availableOn stdenv.hostPlatform libkrun,
>    withLibkrunSEV ? false,
> +  withWamr ? false,
> +  withWasmedge ? true,

Upstream's `configure.ac` marks this `(EXPERIMENTAL)`. Defaulting to `true` adds wasmedge to the closure of every crun consumer (including the `podman` NixOS test). The existing pattern for libkrun (line 22) gates the default with `lib.meta.availableOn`. Consider defaulting to `false` (matching wamr/wasmer) and letting users opt in.
