From: "Peronia" <Peronia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: freshrss: default-user cannot be empty but is set
Date: Wed, 10 Jun 2026 13:33:01 +0000
Message-ID: <530367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/530367
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When I try to start freshrss it crashed right away, saying that the default-user cannot be empty, but it's set.

### Steps to reproduce

I use this config:
```nix
freshrss = {
        enable = true;
        baseUrl = "http://192.168.169.20"; 
        defaultUser = "admin1";
        api.enable = true;
        language = "de";
        pool = "freshrssPool";
        passwordFile = config.age.secrets.freshrss-default-password.path;
        database = {
          host = "db";
          type = "mysql";
          passFile = config.age.secrets.freshrss-db-password.path;
          tableprefix = "freshrss_0_";
        };
```
### Expected behaviour

Freshrss will start

### Screenshots

_No response_

### Relevant log output
```console
Jun 10 15:25:14 test systemd[1]: Starting Set up the state directory for FreshRSS before use...
Jun 10 15:25:15 test freshrss-config-start[1123]: ℹ️ Remember to re-apply the appropriate access rights, such as:        sudo cli/access-permissions.sh
Jun 10 15:25:15 test freshrss-config-start[1172]: FreshRSS error: invalid input: default-user cannot be empty
Jun 10 15:25:15 test freshrss-config-start[1172]: Usage: do-install.php --default-user=<defaultuser> [--environment=<environment>] [--base-url=<baseurl>] [--language=<language>] [--title=<title>] [--allow-anonymous] [--allow-anonymous-refresh] [--auth-type=<authtype>] [--api-enabled] [--allow-robots] [--disable-update] [--db-type=<dbtype>] [--db-host=<dbhost>] [--db-user=<dbuser>] [--db-password=<dbpassword>] [--db-base=<dbbase>] [--db-prefix]
Jun 10 15:25:15 test systemd[1]: freshrss-config.service: Main process exited, code=exited, status=1/FAILURE
Jun 10 15:25:15 test systemd[1]: freshrss-config.service: Failed with result 'exit-code'.
Jun 10 15:25:15 test systemd[1]: Failed to start Set up the state directory for FreshRSS before use.
```
### Additional context

Also I see the default user in the setup script, this looks fine.
NOTE: I already use freshrss on debian, so the DB contains a valid installation. I want to move with the application from debian to nixos.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.6-2-pve, NixOS, 26.11 (Zokor), 26.11.20260531.331800d`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos"`
 - nixpkgs: `not found`

### Notify maintainers

@Stunkymonkey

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
GitHub: https://github.com/NixOS/nixpkgs/issues/530367
