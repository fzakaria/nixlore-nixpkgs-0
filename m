From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/nextcloud: Passwords app crashes
Date: Mon, 14 Jul 2025 11:16:57 +0000
Message-ID: <425060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425060
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Attempting to open the dashboard or passwords app yields a `500 Internal Server Error` message.

### Steps to reproduce

1. Install and enable the [passwords app](https://apps.nextcloud.com/apps/passwords) app with either the Apps Dashboard or the `fetchNextcloudApp` function.
2. Open the passwords app or the dashboard.


### Expected behaviour

Working and accessible passwords app.

### Screenshots

_No response_

### Relevant log output

```console
Jul 12 22:16:47 myhostname Nextcloud[1325]: {"reqId":"iC4m8zhqdVXwKhXJ1091","level":3,"time":"2025-07-12T22:16:47+00:00","remoteAddr":"myip","user":"root","app":"PHP","method":"GET","url":"/apps/dashboard/","message":"Cannot redeclare nix_decode_json_file() (previously declared in /nix/store/lp6a3s7gyqi1c1f7rynp52fc7p8q92rb-nextcloud-config.php:3) at /nix/store/lp6a3s7gyqi1c1f7rynp52fc7p8q92rb-nextcloud-config.php#3","userAgent":"Mozilla/5.0 (X11; Linux x86_64; rv:140.0) Gecko/20100101 Firefox/140.0","version":"31.0.6.2","data":{"app":"PHP"}}
Jul 12 22:16:47 myhostname nginx[1446]: 2025/07/12 22:16:47 [error] 1446#1446: *591 FastCGI sent in stderr: "PHP message: PHP Fatal error: Cannot redeclare nix_decode_json_file() (previously declared in /nix/store/lp6a3s7gyqi1c1f7rynp52fc7p8q92rb-nextcloud-config.php:3) in /nix/store/lp6a3s7gyqi1c1f7rynp52fc7p8q92rb-nextcloud-config.php on line 3" while reading response header from upstream, client: myip, server: cloud.my-domain.de, request: "GET /apps/dashboard/ HTTP/2.0", upstream: "fastcgi://unix:/run/phpfpm/nextcloud.sock:", host: "cloud.my-domain.de"
Jul 12 22:16:58 myhostname systemd[1]: Starting nextcloud-cron.service...
Jul 12 22:16:58 myhostname systemd[1]: Started nextcloud-cron.service.
Jul 12 22:16:58 myhostname nextcloud-cron-start[7785]: PHP Fatal error: Cannot redeclare nix_decode_json_file() (previously declared in /nix/store/lp6a3s7gyqi1c1f7rynp52fc7p8q92rb-nextcloud-config.php:3) in /nix/store/lp6a3s7gyqi1c1f7rynp52fc7p8q92rb-nextcloud-config.php on line 3
```

### Additional context

I tried enabling it without success using 
- webinterface and `fetchNextcloudApp`
- stable 25.05 and unstable 25.11
- nextcloud30 and nextcloud31

Manually disabling passwords using the `nextcloud-occ` command fixes the crashing dashboard.
More context is available on [Discourse](https://discourse.nixos.org/t/nextcloud-passwords-crashes-the-server-dramatically/66517).

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.12.37, NixOS, 25.05 (Warbler), 25.05.20250710.10e6872`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/f4989aa56frar4hhr107kg3dxmvv4g9h-source`

### Notify maintainers

@bachp 
@britter 
@dotlambda 
@Ma27 
@provokateurin 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/425060
