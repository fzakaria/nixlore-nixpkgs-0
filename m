From: "JakeHillion" <JakeHillion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] scx.full: 1.0.14 -> 1.0.15
Date: Tue, 26 Aug 2025 20:53:39 +0000
Message-ID: <437169.rc2302122465@nixpkgs.nixlore.dev>
In-Reply-To: <437169.rc2301489110@nixpkgs.nixlore.dev>
References: <437169@nixpkgs.nixlore.dev> <437169.rc2301489110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437169#discussion_r2302122465
X-GitHub-Login: JakeHillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/scx/scx_rustscheds.nix b/pkgs/os-specific/linux/scx/scx_rustscheds.nix
> @@ -47,7 +47,6 @@ rustPlatform.buildRustPackage {
>        "-C link-args=-lelf"
>        "-C link-args=-lz"
>        "-C link-args=-lzstd"
> -      "-L ${scx.cscheds.dev}/libbpf/src"

> https://github.com/sched-ext/scx/blob/059ce35c31c5d7906d2886b0e1c235ef5b6f6da4/meson.build#L347-L349
> 
> I picked it up from meson.build, but I wonder why the crash though.

Turns out we need a really recent version of libbpf to fix that crash, we vendored it in https://github.com/sched-ext/scx/pull/2592 - would strongly recommend not providing your own libbpf, the Rust built one should work just fine.

> https://github.com/NixOS/nixpkgs/blob/c24b7133aee2224b37bf353a455a0db731f6d38b/pkgs/os-specific/linux/scx/scx_rustscheds.nix#L40-L43
> 
> My question should be to upstream, do we need these as well for buliding only Rust schedulers?

libbpf should all be vendored with Cargo. You should be able to drop them, the only reason meson needed Linux headers is for some bpftrace scripts by memory.
