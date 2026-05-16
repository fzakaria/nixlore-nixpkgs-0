From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/opensnitch: remove IFD
Date: Sat, 16 May 2026 20:45:05 +0000
Message-ID: <521022.rc3253436421@nixpkgs.nixlore.dev>
In-Reply-To: <521022.patch.ab474d84bcc7@nixpkgs.nixlore.dev>
References: <521022@nixpkgs.nixlore.dev> <521022.patch.ab474d84bcc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521022#discussion_r3253436421
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/opensnitch.nix b/nixos/modules/services/security/opensnitch.nix
> @@ -213,13 +130,16 @@ in
>          serviceConfig = {
>            ExecStart =
>              let
> -              preparedSettings = removeAttrs cfg.settings (
> -                lib.optional (cfg.settings.ProcMonitorMethod != "ebpf") "Ebpf"
> -              );
> +              combinedSettingsFile = pkgs.runCommand "opensnitch-config.json" { } ''
> +                ${lib.getExe pkgs.jq} -s '.[0] * .[1]' ${cfg.package}/etc/opensnitchd/default-config.json ${format.generate "config.json" cfg.settings} >"$out"

I just discussed this with @Atemu, who suggested making upstream-defaults optional, similar to https://github.com/NixOS/nixpkgs/blob/d233902339c02a9c334e7e593de68855ad26c4cb/nixos/modules/services/networking/dnscrypt-proxy.nix#L43-L51
https://github.com/NixOS/nixpkgs/blob/d233902339c02a9c334e7e593de68855ad26c4cb/nixos/modules/services/networking/dnscrypt-proxy.nix#L68-L76

The approach is very similar, just using yq instead of jq.
