From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/userborn: manage /etc/sub{u,g}id
Date: Sun, 26 Jul 2026 20:59:51 +0000
Message-ID: <508608.rc3653421734@nixpkgs.nixlore.dev>
In-Reply-To: <508608.patch.e0d32272adf7@nixpkgs.nixlore.dev>
References: <508608@nixpkgs.nixlore.dev> <508608.patch.e0d32272adf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508608#discussion_r3653421734
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/userborn.nix b/nixos/modules/services/system/userborn.nix
> @@ -47,6 +56,24 @@ let
> [...]
> +  bindSubIdFiles = !cfg.static && !immutableEtc && cfg.passwordFilesLocation != "/etc";
> +
> +  # Build-time sub{u,g}id contents for immutable /etc, explicit ranges only.
> +  staticSubIdContents =
> +    rangesAttr:
> +    lib.concatMapStrings (
> +      u: lib.concatMapStrings (r: "${u.name}:${toString r.start}:${toString r.count}\n") u.${rangesAttr}
> +    ) userbornConfig.users;

See my other comment: I don't think this makes sense.
