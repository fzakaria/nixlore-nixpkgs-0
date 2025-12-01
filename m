From: "aster-void" <aster-void@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/firewall: container with `privateNetwork = false;` overrides host's firewall config if firewall is enabled in container
Date: Mon, 01 Dec 2025 13:44:24 +0000
Message-ID: <466817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466817
X-GitHub-Login: aster-void
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

I have a NixOS container enabled, which has `privateNetwork = false` and firewall on (default).

It seems to override host's iptable.

### Steps to reproduce

```nix
{
  containers.firewall-reproduction = {
    autoStart = true;
    privateNetwork = false;
    config = {
      networking.firewall.enable = true;
      networking.firewall.allowedTCPPorts = [22]; # I recommend settings 22 so you can still SSH into it
    };
  };

  networking.firewall.allowedTCPPorts = [22 23];
}
```

When you rebuild it, you will only see TCP port 22 open in

```sh
sudo nixos-firewall-tool show
```

.
my output became this:

```
❯ sudo nixos-firewall-tool show
Chain nixos-fw (1 references)
target     prot opt source               destination         
nixos-fw-accept  all  --  0.0.0.0/0            0.0.0.0/0           
nixos-fw-accept  all  --  0.0.0.0/0            0.0.0.0/0            ctstate RELATED,ESTABLISHED
nixos-fw-accept  tcp  --  0.0.0.0/0            0.0.0.0/0            tcp dpt:22
nixos-fw-accept  icmp --  0.0.0.0/0            0.0.0.0/0            icmptype 8
nixos-fw-log-refuse  all  --  0.0.0.0/0            0.0.0.0/0           
Chain nixos-fw (1 references)
target     prot opt source               destination         
nixos-fw-accept  all  --  ::/0                 ::/0                
nixos-fw-accept  all  --  ::/0                 ::/0                 ctstate RELATED,ESTABLISHED
nixos-fw-accept  tcp  --  ::/0                 ::/0                 tcp dpt:22
DROP       ipv6-icmp --  ::/0                 ::/0                 ipv6-icmptype 137
DROP       ipv6-icmp --  ::/0                 ::/0                 ipv6-icmptype 139
nixos-fw-accept  ipv6-icmp --  ::/0                 ::/0                
nixos-fw-accept  udp  --  ::/0                 fe80::/64            udp dpt:546
nixos-fw-log-refuse  all  --  ::/0                 ::/0
```

whereas it previously was way more than that:
```
❯ sudo nixos-firewall-tool show | wc -l
45
```

### Expected behaviour

I expect it to fail on build, or at least emit a warning.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

❯ nix-shell -p nix-info --run 'nix-info -m'
sync hooks: ✔️ (pre-commit)
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.117, NixOS, 26.05 (Yarara), 26.05.20251130.2d293cb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `""`
 - nixpkgs: `/nix/store/9c4xdyyrn0413jvj2vs8g2za0m3cqw48-nixpkgs/nixpkgs`

### Notify maintainers

Could not find the maintainer field in firewall.nix.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/466817
