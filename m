From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdudaemon: init at 1.1.1
Date: Sat, 18 Apr 2026 22:22:02 +0000
Message-ID: <499230.rc3105926990@nixpkgs.nixlore.dev>
In-Reply-To: <499230.patch.9508002438eb@nixpkgs.nixlore.dev>
References: <499230@nixpkgs.nixlore.dev> <499230.patch.9508002438eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499230#discussion_r3105926990
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/pdudaemon.nix b/nixos/modules/services/hardware/pdudaemon.nix
> @@ -0,0 +1,144 @@
> [...]
> +  config = lib.mkIf cfg.enable {
> +    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ cfg.port ];
> +
> +    systemd.services.pdudaemon = {
> +      after = [ "network-online.target" ];
> +      description = "Control and Queueing daemon for PDUs";
> +      serviceConfig = {
> +        ExecStart = "${lib.getBin pkgs.pdudaemon}/bin/pdudaemon --conf ${configFile}";

```suggestion
        ExecStart = "${lib.getExe pkgs.pdudaemon} --conf ${configFile}";
```
