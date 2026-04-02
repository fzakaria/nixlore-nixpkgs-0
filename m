From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openthread-border-router: init at 0-unstable-2025-06-12
Date: Thu, 02 Apr 2026 05:25:29 +0000
Message-ID: <502388.rc3025969129@nixpkgs.nixlore.dev>
In-Reply-To: <502388.rc3025407432@nixpkgs.nixlore.dev>
References: <502388@nixpkgs.nixlore.dev> <502388.rc3025407432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502388#discussion_r3025969129
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/openthread-border-router.nix b/nixos/modules/services/home-automation/openthread-border-router.nix
> @@ -0,0 +1,308 @@
> [...]
> +        requires = [ "network-online.target" ];
> +        after = [ "network-online.target" ];
> +        environment = {
> +          THREAD_IF = cfg.interfaceName;
> +        };
> +        serviceConfig = {
> +          ExecStartPre = "${utils.escapeSystemdExecArg (lib.getExe' cfg.package "otbr-firewall")} start";
> +          ExecStart = lib.concatStringsSep " " (

I looked into this but it's not a clean fit here. `otbr-agent` takes positional arguments (radio URLs are appended bare after the flags), `--backbone-ifname` can be repeated multiple times, and user-provided values need `escapeSystemdExecArg`. `toCommandLineGNU` doesn't handle any of those cases, so I'd still need the manual list construction for most of the command line.
