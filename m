From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/movim: fails to load the login page
Date: Thu, 25 Dec 2025 17:27:15 +0000
Message-ID: <474157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474157
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Fresh install of movim fails to load a login page with “Unknown error”.

### Steps to reproduce

1. Configure a movim instance like so:
```nix
    services = {
      movim = {
        enable = true;

        domain = "movim.example.com";

        database = {
          type = "postgresql";
          name = "movim";
          user = "movim";
          createLocally = true;
        };

        nginx = {
          enableACME = true;
          forceSSL = true;
        };
      };
    };

```
2. Switch to this configuration.
3. Go to "https://movim.example.com"

### Expected behaviour

Should just work.

### Screenshots

https://github.com/user-attachments/assets/39a71a84-b12d-4c2d-ba85-055ac1c606c8

https://github.com/user-attachments/assets/4c6cee59-add4-4610-84ff-d2988ff38e62
This is Firefox, the same problem persists in Chromium.

### Relevant log output
```console
Dec 25 17:02:31 manwe nginx[64680]: 2025/12/25 17:02:31 [crit] 64680#64680: *3431 stat() "/nix/store/kc0sl7b5ncsrkb95z2rf7jv8qhcz930x-movim-0.32.1/share/php/movim/public/cache/Dialog_dialog.js" failed (13: Permission denied), client: 10.69.1.1, server: [DOMAIN], request: "GET /cache/Dialog_dialog.js?t=1 HTTP/2.0", host: "[DOMAIN]", referrer: "https://[DOMAIN]/login"
Dec 25 17:02:31 manwe nginx[64680]: 2025/12/25 17:02:31 [crit] 64680#64680: *3431 stat() "/nix/store/kc0sl7b5ncsrkb95z2rf7jv8qhcz930x-movim-0.32.1/share/php/movim/public/cache/Dialog_dialog.js" failed (13: Permission denied), client: 10.69.1.1, server: [DOMAIN], request: "GET /cache/Dialog_dialog.js?t=1 HTTP/2.0", host: "[DOMAIN]", referrer: "https://[DOMAIN]/login"
Dec 25 17:02:31 manwe nginx[64680]: 2025/12/25 17:02:31 [crit] 64680#64680: *3431 stat() "/nix/store/kc0sl7b5ncsrkb95z2rf7jv8qhcz930x-movim-0.32.1/share/php/movim/public/cache/Drawer_drawer.js" failed (13: Permission denied), client: 10.69.1.1, server: [DOMAIN], request: "GET /cache/Drawer_drawer.js?t=1 HTTP/2.0", host: "[DOMAIN]", referrer: "https://[DOMAIN]/login"
Dec 25 17:02:31 manwe nginx[64680]: 2025/12/25 17:02:31 [crit] 64680#64680: *3431 stat() "/nix/store/kc0sl7b5ncsrkb95z2rf7jv8qhcz930x-movim-0.32.1/share/php/movim/public/cache/Drawer_drawer.js" failed (13: Permission denied), client: 10.69.1.1, server: [DOMAIN], request: "GET /cache/Drawer_drawer.js?t=1 HTTP/2.0", host: "[DOMAIN]", referrer: "https://[DOMAIN]/login"
Dec 25 17:02:31 manwe nginx[64680]: 2025/12/25 17:02:31 [crit] 64680#64680: *3431 stat() "/nix/store/kc0sl7b5ncsrkb95z2rf7jv8qhcz930x-movim-0.32.1/share/php/movim/public/cache/Preview_preview.js" failed (13: Permission denied), client: 10.69.1.1, server: [DOMAIN], request: "GET /cache/Preview_preview.js?t=1 HTTP/2.0", host: "[DOMAIN]", referrer: "https://[DOMAIN]/login"
Dec 25 17:02:31 manwe nginx[64680]: 2025/12/25 17:02:31 [crit] 64680#64680: *3431 stat() "/nix/store/kc0sl7b5ncsrkb95z2rf7jv8qhcz930x-movim-0.32.1/share/php/movim/public/cache/Preview_preview.js" failed (13: Permission denied), client: 10.69.1.1, server: [DOMAIN], request: "GET /cache/Preview_preview.js?t=1 HTTP/2.0", host: "[DOMAIN]", referrer: "https://[DOMAIN]/login"
Dec 25 17:02:31 manwe nginx[64680]: 2025/12/25 17:02:31 [crit] 64680#64680: *3431 stat() "/nix/store/kc0sl7b5ncsrkb95z2rf7jv8qhcz930x-movim-0.32.1/share/php/movim/public/cache/Notif_notif.js" failed (13: Permission denied), client: 10.69.1.1, server: [DOMAIN], request: "GET /cache/Notif_notif.js?t=1 HTTP/2.0", host: "[DOMAIN]", referrer: "https://[DOMAIN]/login"
Dec 25 17:02:31 manwe nginx[64680]: 2025/12/25 17:02:31 [crit] 64680#64680: *3431 stat() "/nix/store/kc0sl7b5ncsrkb95z2rf7jv8qhcz930x-movim-0.32.1/share/php/movim/public/cache/Notif_notif.js" failed (13: Permission denied), client: 10.69.1.1, server: [DOMAIN], request: "GET /cache/Notif_notif.js?t=1 HTTP/2.0", host: "[DOMAIN]", referrer: "https://[DOMAIN]/login"
Dec 25 17:02:31 manwe nginx[64680]: 2025/12/25 17:02:31 [crit] 64680#64680: *3431 stat() "/nix/store/kc0sl7b5ncsrkb95z2rf7jv8qhcz930x-movim-0.32.1/share/php/movim/public/cache/Toast_toast.js" failed (13: Permission denied), client: 10.69.1.1, server: [DOMAIN], request: "GET /cache/Toast_toast.js?t=1 HTTP/2.0", host: "[DOMAIN]", referrer: "https://[DOMAIN]/login"
Dec 25 17:02:31 manwe nginx[64680]: 2025/12/25 17:02:31 [crit] 64680#64680: *3431 stat() "/nix/store/kc0sl7b5ncsrkb95z2rf7jv8qhcz930x-movim-0.32.1/share/php/movim/public/cache/Toast_toast.js" failed (13: Permission denied), client: 10.69.1.1, server: [DOMAIN], request: "GET /cache/Toast_toast.js?t=1 HTTP/2.0", host: "[DOMAIN]", referrer: "https://[DOMAIN]/login"
Dec 25 17:02:31 manwe nginx[64680]: 2025/12/25 17:02:31 [crit] 64680#64680: *3431 stat() "/nix/store/kc0sl7b5ncsrkb95z2rf7jv8qhcz930x-movim-0.32.1/share/php/movim/public/cache/Visio_visio_utils.js" failed (13: Permission denied), client: 10.69.1.1, server: [DOMAIN], request: "GET /cache/Visio_visio_utils.js?t=1 HTTP/2.0", host: "[DOMAIN]", referrer: "https://[DOMAIN]/login"
Dec 25 17:02:31 manwe nginx[64680]: 2025/12/25 17:02:31 [crit] 64680#64680: *3431 stat() "/nix/store/kc0sl7b5ncsrkb95z2rf7jv8qhcz930x-movim-0.32.1/share/php/movim/public/cache/Visio_visio_utils.js" failed (13: Permission denied), client: 10.69.1.1, server: [DOMAIN], request: "GET /cache/Visio_visio_utils.js?t=1 HTTP/2.0", host: "[DOMAIN]", referrer: "https://[DOMAIN]/login"
```
### Additional context

Logs for `movim.service` and `phpfpm-movim.service` don't contain anything interesting. Nginx on the other hand has these file permission errors. Nginx service/user indeed doesn't have access to these files:
```
[nginx@manwe:/home/azahi]$ ls -lha /nix/store/kc0sl7b5ncsrkb95z2rf7jv8qhcz930x-movim-0.32.1/share/php/movim/public/cache
lrwxrwxrwx 1 root root 27 Jan  1  1970 /nix/store/kc0sl7b5ncsrkb95z2rf7jv8qhcz930x-movim-0.32.1/share/php/movim/public/cache -> /var/lib/movim/public/cache

[nginx@manwe:/home/azahi]$ ls -lha /var/lib/movim/public/cache/Visio_visio_utils.js
ls: cannot access '/var/lib/movim/public/cache/Visio_visio_utils.js': Permission denied
```
This might be unrelated, though.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.58, NixOS, 26.05 (Yarara), 26.05.20251223.8142186`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.4`
 - nixpkgs: `/nix/store/v8da5wgl4qb5dxwcc483j65vb1xl10y6-source`

### Notify maintainers

@toastal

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
GitHub: https://github.com/NixOS/nixpkgs/issues/474157
