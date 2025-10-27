From: "yellowhat" <yellowhat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kubernetes: invalid IPv6 host
Date: Mon, 27 Oct 2025 09:20:16 +0000
Message-ID: <456143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456143
X-GitHub-Login: yellowhat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Hi,
I use NixOS to run a single-node k8s, I just use the `kubernetes` package, not `services.kubernetes` for practical reason.

With recent commits I get the following error on running

    kubeadm
```
# kubeadm init --v=5
I1027 09:13:23.997993     953 initconfiguration.go:122] detected and using CRI socket: unix:///var/run/crio/crio.sock
I1027 09:13:23.998356     953 interface.go:432] Looking for default routes with IPv4 addresses
I1027 09:13:23.998373     953 interface.go:437] Default route transits interface "eth0"
I1027 09:13:23.998556     953 interface.go:209] Interface eth0 is up
I1027 09:13:23.998685     953 interface.go:257] Interface "eth0" has 4 addresses :[10.0.2.15/24 fec0::7dc0:7367:7caa:b1d/64 fec0::5054:ff:fe12:3456/64 fe80::5054:ff:fe12:3456/64].
I1027 09:13:23.998707     953 interface.go:224] Checking addr  10.0.2.15/24.
I1027 09:13:23.998720     953 interface.go:231] IP found 10.0.2.15
I1027 09:13:23.998757     953 interface.go:263] Found valid IPv4 address 10.0.2.15 for interface "eth0".
I1027 09:13:23.998783     953 interface.go:443] Found active IP 10.0.2.15 
I1027 09:13:23.998994     953 kubelet.go:195] the value of KubeletConfiguration.cgroupDriver is empty; setting it to "systemd"
I1027 09:13:23.999087     953 version.go:191] fetching Kubernetes version from URL: https://dl.k8s.io/release/stable-1.txt
[init] Using Kubernetes version: v1.34.1
[preflight] Running pre-flight checks
I1027 09:13:24.320133     953 checks.go:545] validating Kubernetes and kubeadm version
I1027 09:13:24.320265     953 checks.go:150] validating if the firewall is enabled and active
I1027 09:13:24.348696     953 checks.go:185] validating availability of port 6443
I1027 09:13:24.348946     953 checks.go:185] validating availability of port 10259
I1027 09:13:24.348991     953 checks.go:185] validating availability of port 10257
I1027 09:13:24.349030     953 checks.go:262] validating the existence of file /etc/kubernetes/manifests/kube-apiserver.yaml
I1027 09:13:24.349044     953 checks.go:262] validating the existence of file /etc/kubernetes/manifests/kube-controller-manager.yaml
I1027 09:13:24.349054     953 checks.go:262] validating the existence of file /etc/kubernetes/manifests/kube-scheduler.yaml
I1027 09:13:24.349063     953 checks.go:262] validating the existence of file /etc/kubernetes/manifests/etcd.yaml
I1027 09:13:24.349235     953 checks.go:412] validating if the connectivity type is via proxy or direct
I1027 09:13:24.349360     953 checks.go:451] validating http connectivity to first IP address in the CIDR
I1027 09:13:24.349385     953 checks.go:451] validating http connectivity to first IP address in the CIDR
I1027 09:13:24.349394     953 checks.go:86] validating the container runtime
I1027 09:13:24.349987     953 checks.go:621] validating whether swap is enabled or not
I1027 09:13:24.350032     953 checks.go:352] validating the presence of executable losetup
I1027 09:13:24.350469     953 checks.go:352] validating the presence of executable mount
I1027 09:13:24.350492     953 checks.go:352] validating the presence of executable cp
I1027 09:13:24.351015     953 checks.go:498] running all checks
I1027 09:13:24.361286     953 checks.go:383] checking whether the given node name is valid and reachable using net.LookupHost
I1027 09:13:24.361361     953 checks.go:587] validating kubelet version
I1027 09:13:24.416012     953 checks.go:112] validating if the "kubelet" service is enabled and active
	[WARNING Service-Kubelet]: kubelet service is not enabled, please run 'systemctl enable kubelet.service'
I1027 09:13:24.444239     953 checks.go:185] validating availability of port 10250
I1027 09:13:24.444456     953 checks.go:311] validating the contents of file /proc/sys/net/ipv4/ip_forward
I1027 09:13:24.444569     953 checks.go:185] validating availability of port 2379
I1027 09:13:24.444609     953 checks.go:185] validating availability of port 2380
I1027 09:13:24.444660     953 checks.go:225] validating the existence and emptiness of directory /var/lib/etcd
[preflight] Some fatal errors occurred:
	[ERROR HTTPProxyCIDR]: parse "https://[10.96.0.1]:1234/": invalid IPv6 host
	[ERROR FileContent--proc-sys-net-ipv4-ip_forward]: /proc/sys/net/ipv4/ip_forward contents are not set to 1
[preflight] If you know what you are doing, you can make a check non-fatal with `--ignore-preflight-errors=...`
error: error execution phase preflight: preflight checks failed
k8s.io/kubernetes/cmd/kubeadm/app/cmd/phases/workflow.(*Runner).Run.func1
	k8s.io/kubernetes/cmd/kubeadm/app/cmd/phases/workflow/runner.go:262
k8s.io/kubernetes/cmd/kubeadm/app/cmd/phases/workflow.(*Runner).visitAll
	k8s.io/kubernetes/cmd/kubeadm/app/cmd/phases/workflow/runner.go:450
k8s.io/kubernetes/cmd/kubeadm/app/cmd/phases/workflow.(*Runner).Run
	k8s.io/kubernetes/cmd/kubeadm/app/cmd/phases/workflow/runner.go:234
k8s.io/kubernetes/cmd/kubeadm/app/cmd.newCmdInit.func1
	k8s.io/kubernetes/cmd/kubeadm/app/cmd/init.go:133
github.com/spf13/cobra.(*Command).execute
	github.com/spf13/cobra@v1.9.1/command.go:1015
github.com/spf13/cobra.(*Command).ExecuteC
	github.com/spf13/cobra@v1.9.1/command.go:1148
github.com/spf13/cobra.(*Command).Execute
	github.com/spf13/cobra@v1.9.1/command.go:1071
k8s.io/kubernetes/cmd/kubeadm/app.Run
	k8s.io/kubernetes/cmd/kubeadm/app/kubeadm.go:48
main.main
	k8s.io/kubernetes/cmd/kubeadm/kubeadm.go:25
runtime.main
	runtime/proc.go:285
runtime.goexit
	runtime/asm_amd64.s:1693
```
I manages to replicate the behavior with:

    flake.nix
```nix
{
  description = "Test k8s";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs =
    { nixpkgs, ... }:
    {
      nixosConfigurations.test = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          {
            system.stateVersion = "25.11";

            environment = {
              defaultPackages = with nixpkgs.legacyPackages.x86_64-linux; [
                kubernetes
              ];
            };
            virtualisation.cri-o.enable = true;

            virtualisation.vmVariant = {
              # ssh using empty password as root
              services.openssh = {
                enable = true;
                settings = {
                  PermitRootLogin = "yes";
                  PasswordAuthentication = true;
                  PermitEmptyPasswords = "yes";
                  UsePAM = false;
                };
              };
              users.mutableUsers = false;
              users.users.root.hashedPassword = "";

              virtualisation = {
                memorySize = 4096;
                cores = 2;
                forwardPorts = [
                  { from = "host"; host.port = 22; guest.port = 22; }
                ];
              };
            };

          }
        ];
      };
    };
}
```
    flake.lock
```
{
  "nodes": {
    "nixpkgs": {
      "locked": {
        "lastModified": 1761373498,
        "narHash": "sha256-Q/uhWNvd7V7k1H1ZPMy/vkx3F8C13ZcdrKjO7Jv7v0c=",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "6a08e6bb4e46ff7fcbb53d409b253f6bad8a28ce",
        "type": "github"
      },
      "original": {
        "owner": "NixOS",
        "ref": "nixos-unstable",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
    "root": {
      "inputs": {
        "nixpkgs": "nixpkgs"
      }
    }
  },
  "root": "root",
  "version": 7
}
```
If I revert `flake.lock` to `5e2a59a5b1a82f89f2c7e598302a9cacebb72a67`:

    flake.lock
```
{
  "nodes": {
    "nixpkgs": {
      "locked": {
        "lastModified": 1760878510,
        "narHash": "sha256-K5Osef2qexezUfs0alLvZ7nQFTGS9DL2oTVsIXsqLgs=",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "5e2a59a5b1a82f89f2c7e598302a9cacebb72a67",
        "type": "github"
      },
      "original": {
        "owner": "NixOS",
        "ref": "nixos-unstable",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
    "root": {
      "inputs": {
        "nixpkgs": "nixpkgs"
      }
    }
  },
  "root": "root",
  "version": 7
}
```
it works as expected.

### Steps to reproduce

Use `flake.nix` above:

* start VM:
```
nix run .#nixosConfigurations.test.config.system.build.vm --print-build-logs
```
* `ssh root@localhost`
* run `kubeadm init`

### Expected behaviour

`kubeadm init` succeed

### Additional context

_No response_

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.3`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.32.1`
 - channels(root): `""`
 - nixpkgs: `/nix/store/s9la99f4hnhwdqylg4q26rw4v1grcpib-source`
```
### Notify maintainers

@euank @frederictobiasc @marcusramberg @Mic92 @rorosen @wrmilling @yajo

@johanot @offlinehacker @saschagrunert @srhb

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/456143
