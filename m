From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: netdata: no local dashboard
Date: Wed, 03 Jun 2026 11:28:30 +0000
Message-ID: <527521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527521
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

The netdata package builds with `withCloudUi = false`. This changes `ENABLE_DASHBOARD` to `false`.

However, this doesn't only disable the Netdata Cloud UI, but also the local dashboard served on 19999.

I understand that the cloud UI is disabled by default because of the proprietary licensing (?), but the local dashboard can be used, no?

### Steps to reproduce

enable netdata, don't override withCloudUi

### Expected behaviour

localhost:19999 should serve the dashboard



### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

This is how I have it working locally (Claude):
```nix
      # The nixpkgs netdata is built with withCloudUi = false, which sets
      # ENABLE_DASHBOARD=OFF and ships no web UI at all (only swagger files),
      # so every dashboard path 404s while the API still works. Enabling
      # withCloudUi rebuilds netdata from source (slow Go/Rust deps), so
      # instead we fetch just the prebuilt static dashboard that the package
      # would have bundled and point netdata's web root at it. URL + hash are
      # copied from nixpkgs' netdata dashboard-v3-add.patch; bump them in sync
      # when the netdata package version changes.
      netdataDashboard = pkgs.fetchzip {
        url =
          "https://web.archive.org/web/20251210212517if_/https://app.netdata.cloud/agent.tar.gz";
        hash = "sha256-8ovYkvt324l6f0YT6wTG+Y2u7VaVqotAdssnNTtHIEk=";
      };

# ...

      # Serve the separately-fetched dashboard bundle (see netdataDashboard
      # above). The tarball's web root is its agent/ subdirectory. Note: in
      # netdata 2.x the web root is read from [directories] web; the old
      # [web] "web files directory" key is silently ignored.
      services.netdata.config.directories.web = "${netdataDashboard}/agent";
```

Furthermore, overriding `withCloudUi` causes a very lengthy build, and recently the opentelemetry plugin was added which needs a rust compilation which is takes ages. How about adding `withCloudUi = true` as a separate build to the nixos channel?

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.33, NixOS, 26.05 (Yarara), 26.05.20260531.b51242d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/i936ws2xplkqgbzkxkacqqq2dpag3ndf-source`

### Notify maintainers


@mkg20001 @rhoriguchi 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/527521
