From: "yellowhat" <yellowhat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/k3s: autoDeployCharts cannot use helm charts from charts.gitlab.io
Date: Wed, 03 Sep 2025 14:39:39 +0000
Message-ID: <439876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439876
X-GitHub-Login: yellowhat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Hi,

I am getting the following error:

```
# nix run .#nixosConfigurations.test.config.system.build.vm 
error: Cannot build '/nix/store/gcx4v87mcia5arv0q03713qr861l7xvy-charts.gitlab.io--gitlab-runner-0.80.0.tgz.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/x6lv18xrrqr7jqyig7cg424ib5dcrw21-charts.gitlab.io--gitlab-runner-0.80.0.tgz
       Last 1 log lines:
       > Error: looks like "https://charts.gitlab.io/" is not a valid chart repository or cannot be reached: open /homeless-shelter/.cache/helm/repository/ErVhUNSeWWQR+G3q1um-rxHCTSc=-index.yaml: no such file or directory
       For full logs, run:
         nix log /nix/store/gcx4v87mcia5arv0q03713qr861l7xvy-charts.gitlab.io--gitlab-runner-0.80.0.tgz.drv
error: Cannot build '/nix/store/axxxpb0sygpgj9klc6d98yvl1jafzjbj-10-k3s.conf.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/ns3jvjr57784hz0fyznjq24h1hbnmnbi-10-k3s.conf
error: Cannot build '/nix/store/jcprpyfmkx9fw7mzaaqpzgpv59sqp665-tmpfiles.d.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/5r2lwd12sq356mw70wllwyif7wnadsz8-tmpfiles.d
error: Cannot build '/nix/store/p1c7fgm5g47hfkw8yfjyd6s8x1x3dl7i-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/mfqpjbv7yfbwpw9n7a1vrmwy12vh388d-etc
error: Cannot build '/nix/store/wmvhckbdlv7qzrviph4x4wr4pm3zf40l-nixos-system-nixos-25.11.20250902.d0fc308.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/d791x1wyrnrmsjnvcb6szf5fbvgwfs1i-nixos-system-nixos-25.11.20250902.d0fc308
error: Cannot build '/nix/store/hspjv0jx5zmayacvylyxkbr7kjrc3ryr-nixos-vm.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/1nzf135bjgd2w1hxdq8xqxn61p37afjw-nixos-vm
```

```
# curl -I https://charts.gitlab.io/index.yaml
HTTP/2 200 
cache-control: max-age=600
content-type: text/yaml; charset=utf-8
etag: "3838ef9e5242f0a1ec1a1de0a950c32f1afff4ed979474f2e3648f8553c48639"
expires: Wed, 03 Sep 2025 14:45:13 UTC
last-modified: Wed, 27 Aug 2025 17:02:04 GMT
permissions-policy: interest-cohort=()
vary: Origin
x-request-id: 01K4801MZZQXXMCA6W6D9Z2YFZ
content-length: 1448051
date: Wed, 03 Sep 2025 14:35:13 GMT
```

### Steps to reproduce

`flake.nix`:

```nix
{
  description = "Test k3s";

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

            boot.loader.systemd-boot.enable = true;

            services.k3s = {
              enable = true;
              autoDeployCharts = {
                untagged = {
                  name = "gitlab-runner";
                  version = "0.80.0";
                  hash = "sha256-3SdH6BEms7ByNTlhP79Tn/IxxyVKUC13VssVc/Lh02E=";
                  repo = "https://charts.gitlab.io/";
                  targetNamespace = "gitlab-runner-untagged";
                  createNamespace = true;
                };
              };
            };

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

            virtualisation.vmVariant = {
              virtualisation = {
                memorySize = 4096;
                cores = 2;
                useBootLoader = true;
                useSecureBoot = true;
                useEFIBoot = true;
                diskSize = 20 * 1024;
                diskSizeAutoSupported = false;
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

### Expected behaviour

Build is successfull

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.4`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.1`
 - channels(root): `""`
 - nixpkgs: `/nix/store/s9la99f4hnhwdqylg4q26rw4v1grcpib-source`
```

### Notify maintainers

@euank
@frederictobiasc
@marcusramberg
@mic92
@rorosen
@wrmilling
@yajo

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/439876
