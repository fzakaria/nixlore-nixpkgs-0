From: "acrobertson" <acrobertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cloudflare-warp: unable to connect on aarch64-darwin
Date: Sat, 05 Sep 2026 03:31:10 +0000
Message-ID: <560096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/560096
X-GitHub-Login: acrobertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

On `aarch64-darwin`, the WARP app hangs on launch and eventually fails to connect.

### Steps to reproduce

1. On a darwin system, launch the latest version of Cloudflare WARP from the unstable channel (currently `2026.7.1343.0`).
2. It will either get stuck forever on "Setting things up, this only takes a moment..." or eventually display a generic connection error.
3. Run `warp-diag` for diagnostics that display the actual errors.

### Expected behaviour

The app should launch, connect to the service and load the interactive UI.

### Screenshots

https://github.com/user-attachments/assets/7d838d59-da8a-4a8a-a7b0-40b2d58c4b26

https://github.com/user-attachments/assets/97eb06f5-1be1-4008-a8a7-3de6e756639c

### Relevant log output

The output of `warp-diag` reads:
```console
warp_diag: Gathering data from WARP service...
warp_diag: Failed to read conf.json conf_path="/Library/Application Support/Cloudflare/conf.json" e=Os { code: 2, kind: NotFound, message: "No such file or directory" }
warp_diag: Gathering system info and log files (this may take a couple minutes)...
diagnostics::utils::snapshot_utils: Failed to read snapshots directory. Ensure daemon is running err=Os { code: 2, kind: NotFound, message: "No such file or directory" }
warp_diag: Failed to communicate with WARP service over IPC: No such file or directory (os error 2)
```
### Additional context

I believe this package/app was overhauled fairly recently as WARP is transitioning into Cloudflare One. The last PR for this package seemed to rework things on the NixOS side. Maybe the Mac app changed more than was realized at the time.

I downloaded the app directly from Cloudflare and confirmed it opened and connected on my machine without having to run any commands manually. I ran `warp-diag`, and the log about the missing `conf.json` was still there, so I suspect the issue is related to the [`CloudflareWARP` daemon](https://developers.cloudflare.com/cloudflare-one/team-and-resources/devices/cloudflare-one-client/#installation-details).

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.5.0, macOS 26.5.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.8+1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/6bf80a7m11xpxdh0qi5k83721lqxk11s-source`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@marcusramberg @ap-1

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/560096
