From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-podman-exporter: init at 2.0.0
Date: Mon, 25 May 2026 22:08:51 +0000
Message-ID: <507097.rc3300119299@nixpkgs.nixlore.dev>
In-Reply-To: <507097.rc3070227818@nixpkgs.nixlore.dev>
References: <507097@nixpkgs.nixlore.dev> <507097.rc3070227818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507097#discussion_r3300119299
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/podman.nix b/nixos/modules/services/monitoring/prometheus/exporters/podman.nix
> @@ -0,0 +1,164 @@
> [...]
> +  };
> +  serviceOpts = {
> +    # NOTE: this is based on contrib/systemd/system/prometheus-podman-exporter.service
> +    # It was overwritten to pass the custom shellArgs and env variables
> +    serviceConfig = {
> +      DynamicUser = false;
> +      ExecStart = lib.escapeShellArgs ([ (lib.getExe cfg.package) ] ++ args);
> +      TimeoutStopSec = "20s";

On a second look this is probably fine.
