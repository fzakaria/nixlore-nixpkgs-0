From: "rickyelopez" <rickyelopez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dell-bios-fan-control: init package and module
Date: Sun, 16 Nov 2025 21:45:59 +0000
Message-ID: <439978.rc2532262568@nixpkgs.nixlore.dev>
In-Reply-To: <439978.rc2532032921@nixpkgs.nixlore.dev>
References: <439978@nixpkgs.nixlore.dev> <439978.rc2532032921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439978#discussion_r2532262568
X-GitHub-Login: rickyelopez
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

I probably just didn't realize that it was the default, I can remove it. I don't know what the failure modes of this service are, so I don't really want to enable restarts if they weren't already enabled in the reference service def. FWIW, I've never seen this service fail
