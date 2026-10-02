From: "HHR2020" <HHR2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clash-verge-rev: 2.5.2 -> 2.5.10
Date: Fri, 02 Oct 2026 05:42:48 +0000
Message-ID: <567454.rc4163167992@nixpkgs.nixlore.dev>
In-Reply-To: <567454.rc4120374683@nixpkgs.nixlore.dev>
References: <567454@nixpkgs.nixlore.dev> <567454.rc4120374683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567454#discussion_r4163167992
X-GitHub-Login: HHR2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/clash-verge.nix b/nixos/modules/programs/clash-verge.nix
> @@ -83,10 +83,16 @@
> [...]
>          description = "Clash Verge Service Mode";
>          serviceConfig = {
> +          ExecStartPre = pkgs.writeShellScript "clash-verge-install-core" ''
> +            ${lib.getExe' pkgs.coreutils "install"} -d -m 0700 /var/lib/clash-verge-service/cores
> +            ${lib.getExe' pkgs.coreutils "install"} -m 0755 \
> +              ${cfg.package}/bin/verge-mihomo \
> +              /var/lib/clash-verge-service/cores/verge-mihomo
> +          '';

Thanks for pointing this out. Upstream’s [installer copies the core into its managed directory](https://github.com/clash-verge-rev/clash-verge-service-ipc/blob/v2.7.4/src/bin/install_service.rs#L162-L194), and the [service runs that approved copy](https://github.com/clash-verge-rev/clash-verge-service-ipc/blob/v2.7.4/src/core/runtime_generation/assets.rs#L428). The old `ExecStartPre` replicated that behavior.

I've removed the change and the service now uses the core packaged in the Nix store directly. Upstream installs its systemd unit as part of the optional service installation, which is useless on NixOS.
