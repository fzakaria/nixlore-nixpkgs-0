From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dell-bios-fan-control: init package and module
Date: Sun, 16 Nov 2025 15:34:56 +0000
Message-ID: <439978.rc2532032921@nixpkgs.nixlore.dev>
In-Reply-To: <439978.patch.1547ceaf6ba5@nixpkgs.nixlore.dev>
References: <439978@nixpkgs.nixlore.dev> <439978.patch.1547ceaf6ba5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439978#discussion_r2532032921
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/dell-bios-fan-control.nix b/nixos/modules/services/hardware/dell-bios-fan-control.nix
> @@ -0,0 +1,48 @@
> [...]
> +      wantedBy = [ "multi-user.target" ];
> +      before = [ "i8kmon.service" ];
> +      serviceConfig = {
> +        Type = "oneshot";
> +        RemainAfterExit = true;
> +        ExecStart = "${lib.getExe cfg.package} 0";
> +        ExecStop = "${lib.getExe cfg.package} 1";
> +        Restart = "no";

Is there a reason for restarts to be explicitly disabled? This is already the default value if you don't set it, but I can't see why we wouldn't want to retry a round or two if it for some reason failed to do it's thing.
