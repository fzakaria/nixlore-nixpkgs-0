From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: fix systemd-homed fscrypt integration
Date: Wed, 21 Oct 2026 22:07:23 +0000
Message-ID: <569901.rc4342472915@nixpkgs.nixlore.dev>
In-Reply-To: <569901.rc4271681511@nixpkgs.nixlore.dev>
References: <569901@nixpkgs.nixlore.dev> <569901.rc4271681511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569901#discussion_r4342472915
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

Well the second thing I meant by that is that I'm not sure it should be enabled for *all* PAM services. Like I genuinely do not know if that's how it's supposed to be or not. Certainly regular interactive login sessions should have it but I'm not sure about others.
