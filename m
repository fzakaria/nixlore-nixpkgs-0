From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/pki: distrust various roots with compromised intermediates
Date: Tue, 20 Oct 2026 13:16:07 +0000
Message-ID: <576390.rc4325367187@nixpkgs.nixlore.dev>
In-Reply-To: <576390.patch.16ac0cd8f4eb@nixpkgs.nixlore.dev>
References: <576390@nixpkgs.nixlore.dev> <576390.patch.16ac0cd8f4eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576390#discussion_r4325367187
X-GitHub-Login: hesiod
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

stray semicolon? or did you want to add something here?
