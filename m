From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: move pkg-config into nativeBuildInputs
Date: Fri, 14 Nov 2025 23:50:55 +0000
Message-ID: <461728.rc2529274245@nixpkgs.nixlore.dev>
In-Reply-To: <461728.patch.3d37c31dfc7d@nixpkgs.nixlore.dev>
References: <461728@nixpkgs.nixlore.dev> <461728.patch.3d37c31dfc7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461728#discussion_r2529274245
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dns/nsd/default.nix b/pkgs/servers/dns/nsd/default.nix
> @@ -36,13 +35,16 @@ stdenv.mkDerivation rec {
>      substituteInPlace nsd-control-setup.sh.in --replace openssl ${openssl}/bin/openssl
>    '';
>  
> +  nativeBuildInputs = [
> +    pkg-config

This now adds `pkg-config` unconditionally, while before it was required `withSystemd` - is that intended?
