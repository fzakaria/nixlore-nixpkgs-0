From: "sector1209" <sector1209@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/beszel.agent: Default service unit hardening interferes with Intel iGPU monitoring
Date: Thu, 09 Apr 2026 15:36:10 +0000
Message-ID: <508301.c4215486738@nixpkgs.nixlore.dev>
In-Reply-To: <508301@nixpkgs.nixlore.dev>
References: <508301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508301#issuecomment-4215486738
X-GitHub-Login: sector1209
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me this was the minimal configuration, taking anything out broke it:
```nix
{
  lib,
  pkgs,
  ...
}:

  services.beszel.agent = {
    environment = {
      GPU_COLLECTOR = "intel_gpu_top";
    };
    extraPath = [
      # Not needed if using services.xserver.videoDrivers
      pkgs.intel-gpu-tools
    ];
  };

  systemd.services.beszel-agent.serviceConfig = {
    AmbientCapabilities = [ "CAP_PERFMON" ];
    PrivateUsers = lib.mkForce false;
    PrivateDevices = lib.mkForce false;
    SystemCallFilter = lib.mkForce [
      "@system-service"
      "perf_event_open"
    ];
  };

}
```
I should note I'm running this inside a privileged Proxmox LXC container, although I don't think that should change things.

As for Intel's requirements, in my (very limited) understanding, `intel_gpu_top` calls the `perf_events` kernel tool to get its data (which I guess other tools don't?). To do this as an [unprivileged user](https://www.kernel.org/doc/html/latest/admin-guide/perf-security.html#perf-events-access-control) on systems with `kernel.perf_event_paranoid <= 2` (I think 2 is a common default) the systemd service needs the `CAP_PERFMON` ambient capability and the `perf_event_open` system call filter. `NoNewPrivilages=false` is needed to pass `CAP_PERFMON` to the child process (which I guess is running `intel_gpu_top`?).

Apologies if this is obvious and I'm over-explaining, a lot of this is new to me and I'm trying to wrap my head around it!

EDIT: Removed `NoNewPrivilages = false` as unnecessary.
