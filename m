From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] speedtest-ookla-exporter: init at 1.1.4 + nixos/prometheus-exporters: init speedtest-ookla-exporter
Date: Sat, 25 Jul 2026 13:28:26 +0000
Message-ID: <467982.rc3650239191@nixpkgs.nixlore.dev>
In-Reply-To: <467982.patch.e7f146a62b87@nixpkgs.nixlore.dev>
References: <467982@nixpkgs.nixlore.dev> <467982.patch.e7f146a62b87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467982#discussion_r3650239191
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/speedtest-ookla.nix b/nixos/modules/services/monitoring/prometheus/exporters/speedtest-ookla.nix
> @@ -0,0 +1,64 @@
> [...]
> +    serviceConfig = {
> +      StateDirectoryMode = "0750";
> +      StateDirectory = "prometheus-speedtest-ookla-exporter";
> +      WorkingDirectory = "/var/lib/prometheus-speedtest-ookla-exporter";
> +
> +      Environment = [
> +        "PATH=${makeBinPath [ pkgs.ookla-speedtest ]}:$PATH"
> +        "HOME=/var/lib/prometheus-speedtest-ookla-exporter"

FYI, I used to run this exporter with HOME set to a non-persistent directory, for better determinism. Never had an issue:

  serviceConfig.RuntimeDirectory = "prometheus-speedtest-ookla-exporter"
  environment.HOME = "/run/prometheus-speedtest-ookla-exporter"
