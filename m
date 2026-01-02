From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] speechd: fix broken Generic Synth
Date: Fri, 02 Jan 2026 07:54:25 +0000
Message-ID: <475182.rc2657020910@nixpkgs.nixlore.dev>
In-Reply-To: <475182.patch.2844dcd1a540@nixpkgs.nixlore.dev>
References: <475182@nixpkgs.nixlore.dev> <475182.patch.2844dcd1a540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475182#discussion_r2657020910
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/speechd/package.nix b/pkgs/by-name/sp/speechd/package.nix
> @@ -129,7 +135,6 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    postPatch = lib.optionalString withPico ''
>      substituteInPlace src/modules/pico.c --replace "/usr/share/pico/lang" "${svox}/share/pico/lang"
> -    substituteInPlace src/modules/generic.c --replace-fail "/bin/bash" "${runtimeShell}"

This has reached unstable so the problem is fixed. But this line shouldn't be in the withPico contitional block. 🤦 Since this is changed upstream it's good to remove this line.
