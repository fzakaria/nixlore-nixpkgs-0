From: "MithicSpirit" <MithicSpirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/geoclue2: RFC 42 compliance
Date: Tue, 04 Aug 2026 22:18:21 +0000
Message-ID: <548689.rc3716576298@nixpkgs.nixlore.dev>
In-Reply-To: <548689.rc3716138670@nixpkgs.nixlore.dev>
References: <548689@nixpkgs.nixlore.dev> <548689.rc3716138670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548689#discussion_r3716576298
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/geoclue2.nix b/nixos/modules/services/desktops/geoclue2.nix
> @@ -312,63 +413,22 @@ in
> [...]
> -        ${toString cfg.staticLongitude}
> -        ${toString cfg.staticAltitude}
> -        ${toString cfg.staticAccuracy}
> +    environment.etc = {
> +      "geoclue/geoclue.conf".text = ''
> +        ${(ini.generate "" cfg.settings).text}
> +        ${(ini.generate "" appConfig').text}
>        '';

The code looks ugly, but I think this makes the output more readable (settings first, then app configs). Is there a benefit to using `source` instead of more legible text?

If I were to merge the two, I think it'd be better to error or at least warn on overlapping sections, rather than silently merge them.
