From: "konekohana" <konekohana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/ntp: incorrect default ntpd configuration with four pool entries
Date: Thu, 06 Nov 2025 17:56:33 +0000
Message-ID: <459218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459218
X-GitHub-Login: konekohana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

The default ntpd configuration on unstable with just `services.ntp.enable = true;` generates ntpd configuration with the following:
```
pool 0.nixos.pool.ntp.org iburst
 pool 1.nixos.pool.ntp.org iburst
 pool 2.nixos.pool.ntp.org iburst
 pool 3.nixos.pool.ntp.org iburst
```
That seems incorrect, as it subscribes the ntp server to essentially the same pool four times. The [intended way](https://www.ntppool.org/en/use.html) to use the ntp.org pool in ntpd is to generate four `server` entries. With ntpd a single `pool` entry is probably okay too. On my machine `ntpd` with this default configuration resolves and actively uses more than 10 ntp servers after it starts (and then starts using less over time), which seems like a waste of the pool's resources.

The problem was introduced as a side effect of 7d531bc8655aa1466f33f611022cd8de862a41f5, as all default NTP servers (defined by [networking.timeServers](https://github.com/NixOS/nixpkgs/blob/b3d51a0365f6695e7dd5cdf3e180604530ed33b4/nixos/modules/config/networking.nix#L64)) contain the word "pool" in the domain name. That heuristic in general feels a bit iffy and might have more side effects than just this; it might be better to introduce a separate `pool` attribute for configuration of `pool` entries? If there would be an interest for that I could try to make a pull request (could be a nice small exercise as I'm still very new to nix).

### Steps to reproduce

- Enable `ntpd` with `services.ntp.enable = true;` on nixos unstable,
- ensure `networking.timeServers` isn't overwritten anywhere in the system config,
- find current active ntpd configuration file (eg. using `ps ax | grep ntpd`),
- (optionally) restart ntpd (`systemctl restart ntpd`) and list current peers (`ntpq -pn`) to see how many ntpd uses.

### Expected behaviour

ntpd being configured to use four `server`s or one `pool`

### Screenshots

_No response_

### Relevant log output

```console
$ ntpq -pn
     remote           refid      st t when poll reach   delay   offset  jitter
==============================================================================
 0.nixos.pool.nt .POOL.          16 p    -   64    0    0.000   +0.000   0.000
 1.nixos.pool.nt .POOL.          16 p    -   64    0    0.000   +0.000   0.000
 2.nixos.pool.nt .POOL.          16 p    -   64    0    0.000   +0.000   0.000
 3.nixos.pool.nt .POOL.          16 p    -   64    0    0.000   +0.000   0.000
*81.27.192.20    217.31.202.100   2 u   32   64    3    1.408   +0.155   0.117
+194.182.77.109  150.254.190.51   2 u   30   64    3    3.814   +0.334   0.013
-195.58.34.65    194.190.168.1    2 u   29   64    3   44.743   +0.687   0.050
+89.203.251.72   78.108.96.197    2 u   27   64    3    0.724   -0.070   0.143
 176.118.170.235 80.79.27.111     3 u   27   64    3    2.058   +0.020   0.085
 162.159.200.123 10.31.8.178      3 u   25   64    3    0.712   +0.267   0.198
 85.255.9.178    81.25.28.124     2 u   26   64    3    3.840   -0.097   0.106
 85.163.168.227  .PPS.            1 u   23   64    3    6.531   +0.419   0.577
 147.251.48.140  207.241.215.94   2 u   21   64    3    3.343   +0.278   0.037
 195.133.18.24   78.130.168.61    2 u   20   64    3   33.954   -2.939   3.761
 162.159.200.1   10.31.8.178      3 u   19   64    3    0.615   +0.304   0.033
 93.99.104.53    217.31.202.100   2 u   18   64    3    1.413   +0.185   0.079
 188.124.59.142  89.109.251.24    2 u   17   64    3    3.905   +1.367   0.019
 80.211.220.41   105.232.200.76   3 u   17   64    3    3.850   -0.192   0.024
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.12.47, NixOS, 25.11 (Xantusia), 25.11.20251102.b3d51a0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11pre888552.b3d51a0365f6"`
 - nixpkgs: `/nix/store/1wnxdqr2n1pj80lirh9pzsymslx8zd9l-source`

### Notify maintainers

@thoughtpolice 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/459218
