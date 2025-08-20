From: "gupti" <gupti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pihole-ftl: Setting pwhash in settings.webserver.api causes 401s and dashboard reloading
Date: Wed, 20 Aug 2025 02:14:46 +0000
Message-ID: <435150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435150
X-GitHub-Login: gupti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Setting `webserver.api.pwhash` results in a dashboard that repeatedly reloads due to 401 errors. Going to `/login` allows logging in with the set password, but after logging in it redirects to the dashboard that still repeatedly refreshes. Occurs in both Firefox and Chromium.

### Steps to reproduce

Relevant NixConfig with the hash copied from another pihole docker container's `pihole.toml` (password is `pihole`):
```
services.pihole-ftl = {
    enable = true;
    lists = [
      {
        enabled = true;
        description = "Steven Black list";
        type = "block";
        url = "https://raw.githubusercontent.com/StevenBlack/hosts/master/hosts";
      }
    ];
    settings = {
      dns.upstreams = [ "1.1.1.1" ];
      webserver.api.pwhash = "$BALLOON-SHA256$v=1$s=1024,t=32$p2M4OlLbz2IetFKAhRbLTA==$qq7ANG2xvsLR9JWGUUgoqBSI7HTBRQd9LbgrYZiegn0=";
    };
  };

  services.pihole-web = {
    enable = true;
    ports = [ "3080" ];
  };
```
### Expected behaviour

Dashboard redirects unauthenticated users to `/login`, and logged in users can see the dashboard.

### Screenshots

https://github.com/user-attachments/assets/614de70a-7f9f-4128-be76-113e80516831

https://github.com/user-attachments/assets/e66d6c1c-cfab-4f87-b348-ad7880000b56

### Relevant log output
```console
No relevant logs in /var/log/pihole/
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.12.41, NixOS, 25.11 (Xantusia), 25.11pre841808.85dbfc7aaf52`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/kx37nlgm4lx1m8xdvjvnidh5x8j0plk9-nixos/nixos`

### Notify maintainers

@averyvigolo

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
GitHub: https://github.com/NixOS/nixpkgs/issues/435150
