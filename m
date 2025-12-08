From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntfsprogs-plus: correct build inputs
Date: Mon, 08 Dec 2025 10:36:07 +0000
Message-ID: <468921.rc2598042664@nixpkgs.nixlore.dev>
In-Reply-To: <468921.rc2597974387@nixpkgs.nixlore.dev>
References: <468921@nixpkgs.nixlore.dev> <468921.rc2597974387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468921#discussion_r2598042664
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nt/ntfsprogs-plus/package.nix b/pkgs/by-name/nt/ntfsprogs-plus/package.nix
> @@ -30,12 +31,16 @@ stdenv.mkDerivation (finalAttrs: {
>    nativeBuildInputs = [
>      autoreconfHook
>      pkg-config
> +    libgcrypt

> Configure will not succeed without this.

How is this related to putting it in `nativeBuildInputs`?

Could you try `configureFlags = [ "--enable-crypto=no" ];`?
