From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] scx.full: 1.0.14 -> 1.0.15
Date: Thu, 28 Aug 2025 06:35:45 +0000
Message-ID: <437169.rc2306362227@nixpkgs.nixlore.dev>
In-Reply-To: <437169.patch.fc17b15c108a@nixpkgs.nixlore.dev>
References: <437169@nixpkgs.nixlore.dev> <437169.patch.fc17b15c108a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437169#discussion_r2306362227
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/scx/scx_rustscheds.nix b/pkgs/os-specific/linux/scx/scx_rustscheds.nix
> @@ -37,18 +30,6 @@ rustPlatform.buildRustPackage {
> [...]
> -      "-I${scx.cscheds.dev}/libbpf/include/uapi"
> -      "-I${scx.cscheds.dev}/libbpf/include/linux"
> -    ];
> -    RUSTFLAGS = lib.concatStringsSep " " [
> -      "-C relocation-model=pic"
> -      "-C link-args=-lelf"
> -      "-C link-args=-lz"
> -      "-C link-args=-lzstd"

These (except the libbpf linking flag) should be kept I think.
