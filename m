From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libguestfs: switch to fuse3 and unbreak
Date: Mon, 23 Nov 2026 02:05:32 +0000
Message-ID: <581034.rc4661176801@nixpkgs.nixlore.dev>
In-Reply-To: <581034.rc4658951445@nixpkgs.nixlore.dev>
References: <581034@nixpkgs.nixlore.dev> <581034.rc4658951445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581034#discussion_r4661176801
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libguestfs/package.nix b/pkgs/by-name/li/libguestfs/package.nix
> @@ -110,6 +113,12 @@ stdenv.mkDerivation (finalAttrs: {
>    prePatch = ''
>      patchShebangs .
>    '';
> +
> +  postPatch = ''
> +    # Use the FUSE 3 unmount helper instead of relying on FUSE 2 being installed.
> +    substituteInPlace fuse/guestunmount.c --replace-fail fusermount fusermount3

I think Debian always installs a fusermount -> fusermount3 symlink, so it doesn't matter for them
