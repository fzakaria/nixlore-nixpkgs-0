From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42), redux
Date: Fri, 17 Apr 2026 11:34:07 +0000
Message-ID: <500271.rc3099932220@nixpkgs.nixlore.dev>
In-Reply-To: <500271.patch.400aecc29b90@nixpkgs.nixlore.dev>
References: <500271@nixpkgs.nixlore.dev> <500271.patch.400aecc29b90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500271#discussion_r3099932220
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -69,255 +85,607 @@ let
> [...]
>    imports = [
> -    (mkRemovedOptionModule [ "services" "dovecot2" "package" ] "")
>      (mkRemovedOptionModule [
>        "services"
>        "dovecot2"
>        "modules"
>      ] "Now need to use `environment.systemPackages` to load additional Dovecot modules")
> +    (mkRemovedOptionModule [

Thanks for introducing settings to this module!

But is there a reason why you used `mkRemovedOptionModule` here for all of those? Almost all of those options look like they would have worked with `mkRenamedOptionModule` just as well.

The difference downstream is that the latter would just throw an eval warning while the former just outright throws, which means a bit of busy work without a clear reason?

EDIT: Ah i see, it's version-specific :/
