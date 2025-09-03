From: "MithicSpirit" <MithicSpirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/networkmanager,iwd: spotty internet connection
Date: Wed, 03 Sep 2025 17:15:11 +0000
Message-ID: <439914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439914
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When using NetworkManager with the iwd backend, I've been having brief but frequent drops in internet connection that result in websites often failing to load (until refreshed). This has also caused `rclone bisync` to fail pretty much every time.
I suspect this may be a DNS issue (possibly related to the fact I'm also using dnscrypt-proxy, though its logs show nothing of interest), as websites that have loaded once tend to keep working.

### Steps to reproduce

1. Enable NetworkManager with the iwd backend (`networking.networkmanager = {enable = true; wifi.backend = "iwd";};`). Dnscrypt-proxy may also be necessary.
2. Connect to WiFi.
3. Try opening various websites (on different domains) or using rclone.

### Expected behaviour

Connection should work consistently.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Setting `networking.wireless.iwd.settings.DriverQuirks.DefaultInterface = null;` seems to fix the issue, so this was probably introduced with #436696 (it also used to work before then). Note that the linked documentation page no longer exists: https://iwd.wiki.kernel.org/interface_lifecycle#interface_management_in_iwd.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.3, NixOS, 25.11 (Xantusia), 25.11.20250830.d7600c7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.30.2`
 - nixpkgs: `/nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source`



### Notify maintainers

@dtzWill (iwd), @jtojnar (nm)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/439914
