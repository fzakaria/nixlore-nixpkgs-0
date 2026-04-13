From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-podman-exporter: init at 2.0.0
Date: Mon, 13 Apr 2026 01:23:15 +0000
Message-ID: <507097.rc3070493836@nixpkgs.nixlore.dev>
In-Reply-To: <507097.rc3070227818@nixpkgs.nixlore.dev>
References: <507097@nixpkgs.nixlore.dev> <507097.rc3070227818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507097#discussion_r3070493836
X-GitHub-Login: Chaostheorie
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

I don't know, it was just copied over from the [upstream systemd unit file](https://github.com/containers/prometheus-podman-exporter/blob/main/contrib/systemd/system/prometheus-podman-exporter.service). Presumably it might need a bit longer to shutdown?
