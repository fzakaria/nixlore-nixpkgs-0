From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] speedtest-ookla-exporter: init at 1.1.4 + nixos/prometheus-exporters: init speedtest-ookla-exporter
Date: Sat, 25 Jul 2026 13:29:13 +0000
Message-ID: <467982.rc3650240290@nixpkgs.nixlore.dev>
In-Reply-To: <467982.patch.e7f146a62b87@nixpkgs.nixlore.dev>
References: <467982@nixpkgs.nixlore.dev> <467982.patch.e7f146a62b87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467982#discussion_r3650240290
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/speedtest-ookla.nix b/nixos/modules/services/monitoring/prometheus/exporters/speedtest-ookla.nix
> @@ -0,0 +1,64 @@
> [...]
> +        Refresh interval for the speedtest. It will cache the results for the given duration.
> +      '';
> +    };
> +  };
> +
> +  serviceOpts = {
> +    serviceConfig = {
> +      StateDirectoryMode = "0750";

This seems to be needlessly running as root now; it can run as DynamicUser.
