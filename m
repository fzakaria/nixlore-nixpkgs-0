From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: modular services: expose metadata about ports
Date: Sun, 15 Feb 2026 11:52:15 +0000
Message-ID: <490640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490640
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so far, [modular services](https://nixos.org/manual/nixos/stable/#modular-services)' `process` metadata consists of [`argv`](https://github.com/NixOS/nixpkgs/blob/release-25.11/nixos/modules/system/service/portable/service.nix#L42-L53).

to facilitate use of modular services in micro-service like setups, where services run on separate nodes expected to communicate over the network, we could further add metadata on ports.
such info could be used to determine relevant ports to advertise, expose or forward, in run-time environments such as:

- [qemu](https://wiki.qemu.org/Documentation/Networking#Advanced_user_networking_options) - potentially including for our QEMU-based test driver
- [containers](https://docs.docker.com/reference/dockerfile/#expose) - where info on ports might make for a missing link to [generate containers](https://github.com/DeterminateSystems/nix-to-kubernetes/blob/da68e8c0274e1eea7ce66b64ffed1b1bf3e7c5c1/flake.nix#L79) from modular services
- [nomad](https://developer.hashicorp.com/nomad/docs/job-specification/service#port) / [openwonton](https://openwonton.org/docs/job-specification/service)
- [k8s](https://kubernetes.io/docs/concepts/workloads/pods/#using-pods)

relevant considerations here include:

- given services make ports configurable, a way to incorporate that information here
- whether ports use TCP or UDP
- support for multiple ports
    - support for port [ranges](https://search.nixos.org/options?channel=unstable&query=ports&show=nix.firewall.allowedTCPPorts) ([example application](https://docs.bigbluebutton.org/administration/firewall-configuration/#configure-your-firewall) needing that)
    - if service use ports by function, a way to distinguish/annotate those as such ('used' in say nomad)

[PoC not meeting all those considerations yet](https://github.com/NixOS/nixpkgs/commit/7e7a2cfc90d82acc060e09bb49fc1c7e518b9489)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/490640
