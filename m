From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nixosTests.bittorrent
Date: Mon, 02 Mar 2026 12:51:45 +0000
Message-ID: <495821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495821
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Steps to reproduce

The `bittorrent` test currently fails. Quick workaround I found was:

```diff
diff --git a/nixos/tests/bittorrent.nix b/nixos/tests/bittorrent.nix
index 11758605a4eb..752d7d2555e9 100644
--- a/nixos/tests/bittorrent.nix
+++ b/nixos/tests/bittorrent.nix
@@ -83,6 +83,7 @@ in
         networking.nat.externalInterface = "eth1";
         networking.firewall.enable = true;
         networking.firewall.trustedInterfaces = [ "eth2" ];
+        networking.nftables.enable = true;
         networking.interfaces.eth0.ipv4.addresses = [ ];
         networking.interfaces.eth1.ipv4.addresses = [
           {
```

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/job/nixos/unstable/nixos.tests.bittorrent.x86_64-linux

### Relevant log output

```console
router # [   20.458300] systemd[1]: miniupnpd.service: Can't open PID file '/run/miniupnpd.pid' (yet?) after start: No such file or directory
router # [   20.463292] miniupnpd[919]: iptc_init() failed : iptables who? (do you need to insmod?)
router # [   20.472253] miniupnpd[919]: Failed to init redirection engine. EXITING
```

### Additional context

_No response_

### System metadata

N/A

### Notify maintainers

@bobvanderlinden @rbvermaa 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/495821
