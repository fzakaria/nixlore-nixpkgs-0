From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/newt: declarative resource management
Date: Sun, 14 Dec 2025 06:23:43 +0000
Message-ID: <445279.rc2616763070@nixpkgs.nixlore.dev>
In-Reply-To: <445279.patch.17315e63f896@nixpkgs.nixlore.dev>
References: <445279@nixpkgs.nixlore.dev> <445279.patch.17315e63f896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445279#discussion_r2616763070
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/newt.nix b/nixos/modules/services/networking/newt.nix
> @@ -83,7 +107,9 @@ in
>        };
>        # the flag values will all be overwritten if also defined in the env file
>        serviceConfig = {
> -        ExecStart = "${lib.getExe cfg.package} ${lib.cli.toGNUCommandLineShell { } cfg.settings}";
> +        ExecStart = "${lib.getExe cfg.package} ${
> +          lib.cli.toGNUCommandLineShell { } (cfg.settings // { inherit blueprint-file; })

Although I don't think there would be any issues with this `//` operator, given the complexity of the settings file, I would feel more comfortable if this used a recursive update function.
