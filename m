From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockpit-zfs: fix build by pinning nodejs to 22
Date: Mon, 29 Jun 2026 02:11:03 +0000
Message-ID: <530771.rc3488979201@nixpkgs.nixlore.dev>
In-Reply-To: <530771.rc3488112041@nixpkgs.nixlore.dev>
References: <530771@nixpkgs.nixlore.dev> <530771.rc3488112041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530771#discussion_r3488979201
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cockpit-zfs/package.nix b/pkgs/by-name/co/cockpit-zfs/package.nix
> @@ -132,6 +136,18 @@ stdenv.mkDerivation (finalAttrs: {
>    buildPhase = ''
>      runHook preBuild
>  
> +    # Fix tailwindcss require.cache bug (Node 22 + Vite 6 + Yarn PnP issue)

I switched to a simpler solution; just stick to Node.js 22 until the bug is fixed (and updated the comment with more details)
