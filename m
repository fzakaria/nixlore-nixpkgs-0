From: "rickyelopez" <rickyelopez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dell-bios-fan-control: init package and module
Date: Fri, 07 Nov 2025 19:32:54 +0000
Message-ID: <439978.rc2505163353@nixpkgs.nixlore.dev>
In-Reply-To: <439978.rc2404276064@nixpkgs.nixlore.dev>
References: <439978@nixpkgs.nixlore.dev> <439978.rc2404276064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439978#discussion_r2505163353
X-GitHub-Login: rickyelopez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/dell-bios-fan-control.nix b/nixos/modules/services/hardware/dell-bios-fan-control.nix
> @@ -0,0 +1,47 @@
> [...]
> +    systemd.services.dell-bios-fan-control-resume = {
> +      description = "Restart dell-bios-fan-control on resume.";
> +      wants = [ "dell-bios-fan-control.service" ];
> +      wantedBy = [ "suspend.target" ];
> +      after = [ "suspend.target" ];
> +      serviceConfig = {
> +        Type = "simple";
> +        ExecStart = "${pkgs.bash}/bin/sh -c '${pkgs.coreutils}/bin/sleep 30 && ${config.systemd.package}/bin/systemctl --no-block restart dell-bios-fan-control.service'";

great suggestions, thanks! made the changes and confirmed that this works as intended: the service pre-start triggers immediately upon waking from suspend, sleeps for 30s, and then runs the ExecStart.
