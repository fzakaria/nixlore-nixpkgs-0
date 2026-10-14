From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: fix systemd-homed fscrypt integration
Date: Wed, 14 Oct 2026 13:53:12 +0000
Message-ID: <569901.rc4271681511@nixpkgs.nixlore.dev>
In-Reply-To: <569901.patch.296de7046a9e@nixpkgs.nixlore.dev>
References: <569901@nixpkgs.nixlore.dev> <569901.patch.296de7046a9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569901#discussion_r4271681511
X-GitHub-Login: ElvishJerricco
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

It probably doesn't really make sense for this to be conditioned on `homed`. AFAICT this should pretty much be enabled for all normal user login sessions.
