From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: fix systemd-homed fscrypt integration
Date: Sun, 15 Nov 2026 05:07:17 +0000
Message-ID: <569901.rc4577116378@nixpkgs.nixlore.dev>
In-Reply-To: <569901.rc4271681511@nixpkgs.nixlore.dev>
References: <569901@nixpkgs.nixlore.dev> <569901.rc4271681511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569901#discussion_r4577116378
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -1565,6 +1565,16 @@ let
>                  control = "optional";
>                  modulePath = "${package}/lib/security/pam_umask.so";
>                }
> +              {
> +                name = "keyinit";
> +                enable = config.services.homed.enable;

Sorry for the delay. Took a second look at the `pam_keyinit` documentation and you're right, this should definitely not be set for non-login sessions (e.g. `su`, `sudo`). I've re-used `security.pam.services.<name>.setLoginUid`, whose description seems fitting for meaning "this is a PAM service that provides a login session".
