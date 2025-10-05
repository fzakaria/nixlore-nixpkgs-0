From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dell-bios-fan-control: init package and module
Date: Sun, 05 Oct 2025 04:54:28 +0000
Message-ID: <439978.rc2404276064@nixpkgs.nixlore.dev>
In-Reply-To: <439978.patch.1547ceaf6ba5@nixpkgs.nixlore.dev>
References: <439978@nixpkgs.nixlore.dev> <439978.patch.1547ceaf6ba5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439978#discussion_r2404276064
X-GitHub-Login: h7x4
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

Consider moving the sleep to the pre phase. It also should probably block, this service should not be considered successfully run if the restart fails.

```suggestion
        ExecStartPre = "${pkgs.coreutils}/bin/sleep 30";
        ExecStart = "${config.systemd.package}/bin/systemctl restart dell-bios-fan-control.service";
```
