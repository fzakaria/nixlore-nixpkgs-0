From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnetCorePackages_{8..11}: add support for cross compilation
Date: Fri, 25 Sep 2026 22:36:23 +0000
Message-ID: <564606.rc4109169342@nixpkgs.nixlore.dev>
In-Reply-To: <564606.patch.14f433c5825b@nixpkgs.nixlore.dev>
References: <564606@nixpkgs.nixlore.dev> <564606.patch.14f433c5825b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564606#discussion_r4109169342
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/source/vmr.nix b/pkgs/development/compilers/dotnet/source/vmr.nix
> @@ -550,6 +578,7 @@ stdenv.mkDerivation {
>      platforms = [
>        "x86_64-linux"
>        "aarch64-linux"
> +      "riscv64-linux"

This also enables native `riscv64-linux` builds, which fail because there's no `linux-riscv64` bootstrap SDK. Keep native builds disabled until a bootstrap is available.
