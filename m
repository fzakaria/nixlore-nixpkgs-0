From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-podman-exporter: init at 2.0.0
Date: Mon, 13 Apr 2026 01:33:11 +0000
Message-ID: <507097.rc3070510352@nixpkgs.nixlore.dev>
In-Reply-To: <507097.rc3070230356@nixpkgs.nixlore.dev>
References: <507097@nixpkgs.nixlore.dev> <507097.rc3070230356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507097#discussion_r3070510352
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/podman.nix b/nixos/modules/services/monitoring/prometheus/exporters/podman.nix
> @@ -0,0 +1,164 @@
> [...]
> +        type = types.nullOr types.int;
> +        default = null;
> +        description = "Duration (seconds) to retrieve container, size and refresh the cache";
> +      };
> +      enableAll = mkOption {
> +        type = types.nullOr types.bool;
> +        default = null;
> +        description = "Enable all collectors by default";

[Upstreams default](https://github.com/containers/prometheus-podman-exporter/blob/bb169d35614faf51d61ee79c261c893144bfbc2b/cmd/root.go#L91) flag value is already `false`, I don't think we need to override their default with the same  value?
