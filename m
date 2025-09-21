From: "averyvigolo" <averyvigolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pihole-ftl: Fix files.macvendor setting, and download database (fixes #428282)
Date: Sun, 21 Sep 2025 16:28:39 +0000
Message-ID: <428690.rc2366298931@nixpkgs.nixlore.dev>
In-Reply-To: <428690.rc2330320680@nixpkgs.nixlore.dev>
References: <428690@nixpkgs.nixlore.dev> <428690.rc2330320680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428690#discussion_r2366298931
X-GitHub-Login: averyvigolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pihole-ftl-setup-script.nix b/nixos/modules/services/networking/pihole-ftl-setup-script.nix
> @@ -22,8 +22,10 @@ in
>    pihole="${lib.getExe pihole}"
>    jq="${lib.getExe pkgs.jq}"
>  
> +  ${lib.getExe pkgs.curl} "${lib.strings.escapeShellArg cfg.macvendorURL}" -o "${cfg.settings.files.macvendor}"

Thanks, good call. I also went ahead and made it non-fatal, because we don't want a hard dependency on an external website.
