From: "linuxmobile" <linuxmobile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] evil-winrm: 3.5 -> 3.7, fix kerberos issue, add ssl provider support
Date: Wed, 15 Oct 2025 14:49:57 +0000
Message-ID: <452021.rc2432878188@nixpkgs.nixlore.dev>
In-Reply-To: <452021.rc2431611229@nixpkgs.nixlore.dev>
References: <452021@nixpkgs.nixlore.dev> <452021.rc2431611229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452021#discussion_r2432878188
X-GitHub-Login: linuxmobile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ev/evil-winrm/package.nix b/pkgs/by-name/ev/evil-winrm/package.nix
> @@ -38,6 +57,11 @@ stdenv.mkDerivation rec {
>      cp evil-winrm.rb $out/bin/evil-winrm
>    '';
>  
> +  postFixup = lib.optionalString sslLegacyProvider ''
> +    wrapProgram $out/bin/evil-winrm --prefix OPENSSL_CONF : "${openssl_conf}"

You're 100% right, sorry. I really miss that
