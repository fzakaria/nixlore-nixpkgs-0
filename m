From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-nvidia-gpu-exporter: use addDriverRunpath to allow nvml collection
Date: Fri, 09 Oct 2026 16:26:10 +0000
Message-ID: <571798.c6084932548@nixpkgs.nixlore.dev>
In-Reply-To: <571798@nixpkgs.nixlore.dev>
References: <571798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571798#issuecomment-6084932548
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right now I'm overriding the `ExecStart` to use the nvml, curious about how you think we'd do a toggle for this in the prom exporter config. I haven't looked at the prom exporter base yet to see if I can just add options, will check that out. (`extraFlags` with the `--collect.backend=nvml` isn't sufficient as the exporter errors if used in conjunction with `--nvidia-smi-command...`)

I could just filter out the nvidia-smi-command if collect.backend=nvml is in the extraFlags but that seems bleh as well.

```nix
  systemd.services.prometheus-nvidia-gpu-exporter.serviceConfig.ExecStart = lib.mkForce ''
    ${pkgs.prometheus-nvidia-gpu-exporter}/bin/nvidia_gpu_exporter \
      --web.listen-address ${cfg.listenAddress}:${toString cfg.port} \
      --collect.backend=nvml \
      ${lib.concatStringsSep " " cfg.extraFlags}
  '';
```

@ck3d what do you think?
