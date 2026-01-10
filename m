From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deja-dup: fix fusermount permission error
Date: Sat, 10 Jan 2026 11:59:42 +0000
Message-ID: <478621.rc2678597257@nixpkgs.nixlore.dev>
In-Reply-To: <478621.rc2678288087@nixpkgs.nixlore.dev>
References: <478621@nixpkgs.nixlore.dev> <478621.rc2678288087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478621#discussion_r2678597257
X-GitHub-Login: Aleksanaa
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

You can use
```
# Make it find fusermount setuid wrapper
postPatch = ''
  substituteInPlace libdeja/find-fusermount \
    --replace-fail "command -pv" "command -v"
'';
```
