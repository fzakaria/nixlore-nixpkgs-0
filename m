From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/resolved: RFC42 style settings
Date: Fri, 31 Oct 2025 07:48:28 +0000
Message-ID: <445089.rc2480416283@nixpkgs.nixlore.dev>
In-Reply-To: <445089.patch.3caa04962917@nixpkgs.nixlore.dev>
References: <445089@nixpkgs.nixlore.dev> <445089.patch.3caa04962917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445089#discussion_r2480416283
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/resolved.nix b/nixos/modules/system/boot/resolved.nix
> @@ -11,24 +11,38 @@ let
> [...]
> -    ${optionalString (cfg.domains != [ ]) "Domains=${concatStringsSep " " cfg.domains}"}
> -    LLMNR=${cfg.llmnr}
> -    DNSSEC=${cfg.dnssec}
> -    DNSOverTLS=${cfg.dnsovertls}
> -    ${config.services.resolved.extraConfig}
> -  '';
> -
> +  format = pkgs.formats.systemd { };

Huh. TIL we have a `formats.systemd`, and I'm not sure it's right? Almost everywhere else, we use `settingsToSections`, e.g. in `logind`: https://github.com/NixOS/nixpkgs/blob/6a08e6bb4e46ff7fcbb53d409b253f6bad8a28ce/nixos/modules/system/boot/systemd/logind.nix#L64-L65

At the very least, this PR should also be using `settingsToSections`. Now, realistically, I suppose we should redo `formats.systemd` to not use the INI generator, since technically systemd format differs from INI in subtle ways. I'm not really sure though, and it seems out of scope for this PR. @LordGrimmauld, would like your thoughts on this though.
