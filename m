From: "richiejp" <richiejp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] voxinput: 0.4.0 -> 0.6.1
Date: Sat, 16 Aug 2025 05:44:04 +0000
Message-ID: <434095.rc2280257520@nixpkgs.nixlore.dev>
In-Reply-To: <434095.rc2280001192@nixpkgs.nixlore.dev>
References: <434095@nixpkgs.nixlore.dev> <434095.rc2280001192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434095#discussion_r2280257520
X-GitHub-Login: richiejp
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

I don't remember doing this either, possibly I thought it could one day run on BSD or I thought it was the canonical way to guard patchElf. Apparently PulseAudio does run on BSD.
