From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/displayManager: replace ad-hoc type // { check } overrides
Date: Mon, 01 Jun 2026 08:44:47 +0000
Message-ID: <525738.rc3332807289@nixpkgs.nixlore.dev>
In-Reply-To: <525738.rc3327314024@nixpkgs.nixlore.dev>
References: <525738@nixpkgs.nixlore.dev> <525738.rc3327314024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525738#discussion_r3332807289
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/default.nix b/nixos/modules/services/display-managers/default.nix
> @@ -211,6 +184,14 @@ in
> [...]
>          '';
>        }
> +      {
> +        assertion = cfg.defaultSession == null || lib.elem cfg.defaultSession cfg.sessionData.sessionNames;
> +        message = ''
> +          Default graphical session, '${toString cfg.defaultSession}', not found.
> +          Valid names for 'services.displayManager.defaultSession' are:
> +            ${lib.concatStringsSep "\n    " cfg.sessionData.sessionNames}

Agreed, but i would defer to a later PR.
