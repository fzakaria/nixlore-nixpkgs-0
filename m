From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quartus-prime: fixes for emulation under Rosetta2
Date: Wed, 28 Oct 2026 20:05:50 +0000
Message-ID: <576729.rc4405511451@nixpkgs.nixlore.dev>
In-Reply-To: <576729.rc4371449699@nixpkgs.nixlore.dev>
References: <576729@nixpkgs.nixlore.dev> <576729.rc4371449699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576729#discussion_r4405511451
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quartus-prime-lite/quartus.nix b/pkgs/by-name/qu/quartus-prime-lite/quartus.nix
> @@ -110,6 +112,11 @@ stdenv.mkDerivation (finalAttrs: {
>      fi
>      set -e
>  
> +    # vendored library contains undocumented x87 instruction FFREEP
> +    # that rosetta-linux does not support; patch it out with the

Sounds good to me, think this is ready to ship then
