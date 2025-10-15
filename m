From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] evil-winrm: 3.5 -> 3.7, fix kerberos issue, add ssl provider support
Date: Wed, 15 Oct 2025 08:29:28 +0000
Message-ID: <452021.rc2431611229@nixpkgs.nixlore.dev>
In-Reply-To: <452021.patch.425fe9b34aec@nixpkgs.nixlore.dev>
References: <452021@nixpkgs.nixlore.dev> <452021.patch.425fe9b34aec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452021#discussion_r2431611229
X-GitHub-Login: wegank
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

I don't think you can change line without `\` at the end, though? Have you tested building with `sslLegacyProvider = true`?
