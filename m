From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/pki: distrust various roots with compromised intermediates
Date: Tue, 20 Oct 2026 13:18:29 +0000
Message-ID: <576390.rc4325390296@nixpkgs.nixlore.dev>
In-Reply-To: <576390.rc4325367187@nixpkgs.nixlore.dev>
References: <576390@nixpkgs.nixlore.dev> <576390.rc4325367187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576390#discussion_r4325390296
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/ca.nix b/nixos/modules/security/ca.nix
> @@ -8,7 +8,15 @@ let
>    cfg = config.security.pki;
>  
>    cacertPackage = pkgs.cacert.override {
> -    blacklist = cfg.caCertificateBlacklist;
> +    blacklist = cfg.caCertificateBlacklist ++ [
> +      # CVE-2026-111943;

there was a url next to it before, but that only applied to emsign g3.
