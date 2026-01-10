From: "i-love-lean" <i-love-lean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deja-dup: fix fusermount permission error
Date: Sat, 10 Jan 2026 16:11:31 +0000
Message-ID: <478621.rc2678786939@nixpkgs.nixlore.dev>
In-Reply-To: <478621.rc2678288087@nixpkgs.nixlore.dev>
References: <478621@nixpkgs.nixlore.dev> <478621.rc2678288087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478621#discussion_r2678786939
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

That causes the error `mount helper output: fusermount not found`. Maybe we should instead patch the `find-fusermount` script to check if `/run/wrappers/bin/fusermount` exists and otherwise use the output of `command -pv`?
