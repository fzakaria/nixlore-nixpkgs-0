From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/nextcloud: nextcloud-setup fails when in maintenance mode
Date: Tue, 27 Oct 2026 08:58:53 +0000
Message-ID: <579589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/579589
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

After a failed update, my nextcloud went into 'maintenance mode'.

After applying the fix, `nextcloud-setup` failed with:

```
Oct 27 08:42:38 nixos nextcloud-setup-start[2687420]: Nextcloud is in maintenance mode, only AppAPI commands are loaded.
Oct 27 08:42:38 nixos nextcloud-setup-start[2687420]: Commands provided by other apps are unavailable.
Oct 27 08:42:38 nixos nextcloud-setup-start[2687420]: Nextcloud is in maintenance mode
Oct 27 08:42:38 nixos nextcloud-setup-start[2687420]: Maybe an upgrade is already in process. Please check the logfile (data/nextcloud.log). If you want to re-run the upgrade procedure, remove the "maintenance mode" from config.php and call this script again.
Oct 27 08:42:38 nixos systemd[1]: nextcloud-setup.service: Main process exited, code=exited, status=2/INVALIDARGUMENT
Oct 27 08:42:38 nixos systemd[1]: nextcloud-setup.service: Failed with result 'exit-code'.
Oct 27 08:42:38 nixos systemd[1]: Failed to start nextcloud-setup.service.
```

### Steps to reproduce

(unchecked): put nextcloud in maintenance mode with `nextcloud-occ maintenance:mode --on` and make a change to nextcloud to trigger the setup script

### Expected behaviour

Either take Nextcloud out of maintenance mode when running nextcloud-setup, or make sure the error message mentions `nextcloud-occ maintenance:mode --off`.

Taking Nextcloud out of maintenance mode when running nextcloud-setup is the most convenient option, but I suppose that might be risky when nextcloud was put into maintenance mode intentionally. The upstream error message saying `upgrade procedure, remove the "maintenance mode" from config.php` isn't so helpful in our case (where is config.php? do we even have it?), it would be good to be more specific.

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
 - host os: `Linux 6.18.39, NixOS, 26.11 (Zokor), 26.11.20261021.c53532a`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `not found`
```

### Notify maintainers

@Ma27 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/579589
