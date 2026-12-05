From: "malte-v" <malte-v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libguestfs: switch to fuse3 and unbreak
Date: Sat, 05 Dec 2026 10:35:52 +0000
Message-ID: <581034.rc4810521896@nixpkgs.nixlore.dev>
In-Reply-To: <581034.rc4658951445@nixpkgs.nixlore.dev>
References: <581034@nixpkgs.nixlore.dev> <581034.rc4658951445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581034#discussion_r4810521896
X-GitHub-Login: malte-v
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

i see, thanks!
