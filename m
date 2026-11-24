From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-pam: enable checks
Date: Tue, 24 Nov 2026 20:32:25 +0000
Message-ID: <592590.rc4686151150@nixpkgs.nixlore.dev>
In-Reply-To: <592590.rc4686069649@nixpkgs.nixlore.dev>
References: <592590@nixpkgs.nixlore.dev> <592590.rc4686069649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592590#discussion_r4686151150
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linux-pam/package.nix b/pkgs/by-name/li/linux-pam/package.nix
> @@ -122,9 +130,27 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +
> +  doInstallCheck = true;
> +
> +  preInstallCheck = ''
> +    touch $out/etc/pam.d/{dummy,other}
> +  '';
> +
> +  # hack: pam tests try to read $vendordir/pam.d/{other,dummy} and fail of those don't exist

fixed
