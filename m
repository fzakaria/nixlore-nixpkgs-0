From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing Documentation: headscale (minor but breaking change on 25.11)
Date: Sat, 13 Dec 2025 09:44:36 +0000
Message-ID: <470399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470399
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the problem

In 25.05, such a minimal config of headscale was working:
```nix
services.headscale = {
  enable = true;
  port = headscalePort;
  settings = {
    server_url = "https://headscale.test";
    ip_prefixes = [
      "100.64.0.0/10"
      "fd7a:115c:a1e0::/48"
    ];
    derp.server = {
      enabled = true;
      region_id = 999;
      stun_listen_addr = "0.0.0.0:${toString stunPort}";
    };
    dns.base_domain = "example"; # default is .test otherwise
  };
};
```

With the upgrade to NixOS 25.11, the service cannot start after booting/switching because of following error:
```
headscale-start[927]: 2025-12-13T09:28:14Z FTL github.com/juanfont/headscale/cmd/headscale/cli/serve.go:32 > Error initializing error="loading configuration: Fatal config error: dns.nameservers.global must be set when dns.override_local_dns is true"
```

IMO the possibility for this should at least be mentioned in the Release Notes for 25.11 because
1. This breaks a previously running, somewhat minimalistic setup.
2. This issue is not catched at build time.
3. (I’m not sure but this could also be change of the default configuration, possibly breaking running setups in non-obvious ways.)

### Proposed solution

```markdown
1. Add to the Release Notes of 25.11 the hint that headscale changed either its default configuration or its internal config check, resulting into buildable configs where headscale does no longer work properly.
2. Maybe, if easily possible, check the headscale configuration at build time to catch such fatal config errors before switching into a broken configuration.
```

### Notify maintainers

@kradalby @misterio77 (maintainers of the [headscale NixOS module](https://github.com/NixOS/nixpkgs/blob/777c60fd171699ed11256328bb52eedf19ee08d4/nixos/modules/services/networking/headscale.nix#L705-L708)) 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this request is not already implemented in the latest [NixOS](https://nixos.org/manual/nixos/unstable/) or [Nixpkgs](https://nixos.org/manual/nixpkgs/unstable/) manuals.
- [x] I assert that this is not a [duplicate of an existing documentation issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%229.needs%3A+documentation%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/470399
