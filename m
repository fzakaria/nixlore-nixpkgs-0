From: "i-love-lean" <i-love-lean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deja-dup: fix fusermount permission error
Date: Sat, 10 Jan 2026 04:18:19 +0000
Message-ID: <478621.rc2678305020@nixpkgs.nixlore.dev>
In-Reply-To: <478621.rc2678288087@nixpkgs.nixlore.dev>
References: <478621@nixpkgs.nixlore.dev> <478621.rc2678288087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478621#discussion_r2678305020
X-GitHub-Login: i-love-lean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deja-dup/package.nix b/pkgs/by-name/de/deja-dup/package.nix
> @@ -60,13 +60,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    ];
>  
>    mesonFlags = [
>      # Check https://gitlab.gnome.org/World/deja-dup/-/blob/main/meson.options
>      (lib.mesonOption "borg_command" (lib.getExe borgbackup))
>      (lib.mesonOption "duplicity_command" (lib.getExe duplicity))
> -    (lib.mesonOption "fusermount_command" (lib.getExe' fuse "fusermount"))
> +    (lib.mesonOption "fusermount_command" "/run/wrappers/bin/fusermount3")

Unfortunately deleting that line entirely and making deja-dup search for `fusermount3` doesn't work, because [deja-dup uses `command -pv` to find `fusermount3`](https://gitlab.gnome.org/World/deja-dup/-/blob/775b87c2dc13203d3c2260ccee031d465fad4b0c/libdeja/find-fusermount#L24), which returns `/run/current-system/sw/bin/fusermount3` instead of the setuid wrapper.
