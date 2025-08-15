From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] voxinput: 0.4.0 -> 0.6.1
Date: Fri, 15 Aug 2025 22:53:50 +0000
Message-ID: <434095.rc2280001192@nixpkgs.nixlore.dev>
In-Reply-To: <434095.patch.4c37c67bbe11@nixpkgs.nixlore.dev>
References: <434095@nixpkgs.nixlore.dev> <434095.patch.4c37c67bbe11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434095#discussion_r2280001192
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/voxinput/package.nix b/pkgs/by-name/vo/voxinput/package.nix
> @@ -44,7 +60,7 @@ buildGoModule (finalAttrs: {
>      echo 'KERNEL=="uinput", GROUP="input", MODE="0620", OPTIONS+="static_node=uinput"' > $out/lib/udev/rules.d/99-voxinput.rules
>    '';
>  
> -  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
> +  postFixup = lib.optionalString stdenv.hostPlatform.isElf ''

I don't understand why the `flake.nix` changed to this

https://github.com/richiejp/VoxInput/blob/9789e54031c328c068a972b825edd25a9125fd84/flake.nix#L73
