From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 0.14.0 -> 0.14.5
Date: Tue, 07 Oct 2025 14:20:34 +0000
Message-ID: <449443.rc2410815428@nixpkgs.nixlore.dev>
In-Reply-To: <449443.rc2410115595@nixpkgs.nixlore.dev>
References: <449443@nixpkgs.nixlore.dev> <449443.rc2410115595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449443#discussion_r2410815428
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -105,10 +105,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> -        x86_64-linux = "sha256-ZIwhqdwlUO61ZXDwgjvKTJAB312pJG8bfbIHJcjdX1w=";
> -        aarch64-linux = "sha256-D0lw7fPlk86AXlAO6OCydTvUrDrQ/eWm1Q3QSApL5ic=";
> -        x86_64-darwin = "sha256-tUwMQv1z0oJpr0S5n+aaaQPOoAQVqnaS7SHuTdWzrPA=";
> -        aarch64-darwin = "sha256-KoZd2Plm5lnDCebMZdtCJuy1qwfFJYbeeY8ttIw7oc4=";
> +        x86_64-linux = "sha256-p01odCHK8++numXipx1p9qJ+bvZuGjBnV9GZRg0iQLY=";
> +        aarch64-linux = "sha256-0tEytHUBX668ub4paErxIVNDbtRvBiGNzcyeEAEISYo=";
> +        x86_64-darwin = "sha256-ZXBWUvQY6/C+YEEeaVpOdEAmLZh7Ahk4EGSgOnIIhjc=";
> +        aarch64-darwin = "sha256-5RDzxo2bWA1D0RQAVPorU0ZkIKX2LtDNpFlVkqi9zck=";

I'm on an `aarch64-darwin` machine - I think that is required to get the hashes for darwin platforms. On darwin the linux hashes can be calculated with the [linux-builder](https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-nix.linux-builder.enable).
On linux platforms (and also on the linux-builder) you can emulate other platforms by setting [`boot.binfmt.emulatedSystems`](https://nixos.org/manual/nixos/stable/options#opt-boot.binfmt.emulatedSystems)accordingly. In my case, I'm enabling `x86_64-linux` support on my `aarch64-linux` builder. With that I can generate the hash for all four systems using `nix-build -A opencode.node_modules --system <platform>`.

When you're using `aarch64-darwin` have a look at [my linux-builder config](https://github.com/delafthi/dotfiles/blob/main/system/darwin/linux-builder.nix).
