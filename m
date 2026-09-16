From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager: drop libgcrypt
Date: Wed, 16 Sep 2026 10:14:37 +0000
Message-ID: <563825.rc4024869947@nixpkgs.nixlore.dev>
In-Reply-To: <563825.patch.5c8de9484d1a@nixpkgs.nixlore.dev>
References: <563825@nixpkgs.nixlore.dev> <563825.patch.5c8de9484d1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563825#discussion_r4024869947
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/networkmanager/package.nix b/pkgs/by-name/ne/networkmanager/package.nix
> @@ -231,7 +230,6 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    propagatedBuildInputs = [
>      gnutls
> -    libgcrypt

Note: this is a *propagated* build input, so removing this may cause breakage on consumers which got supplied a `libgcrypt` indirectly. I'll run a `nixpkgs-review` to make sure before i merge, but other than that this looks fine.
