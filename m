From: "DuckInTub" <DuckInTub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pihole-ftl: macvendor.db is missing due to a typo.
Date: Fri, 25 Jul 2025 10:44:56 +0000
Message-ID: <428282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428282
X-GitHub-Login: DuckInTub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

pihole-ftl fails to fetch macvendor information using sqlite3 due to the table and database being missing.
This results in an error: `no such table: macvendor`.

### Steps to reproduce

Simply install pihole, pihole-web and pihole-ftl, and configure them.

Here is the relevant parts of configuration.nix
```nix
{pkgs}: {
  environment.systemPackages = with pkgs; [
    pihole
    pihole-web
    pihole-ftl
  ];

  services = {
    pihole-web.enable = true;
    pihole-web.ports = [8000];

    pihole-ftl = {
      enable = true;
      settings = {
        dns.upstreams = ["1.1.1.1" "1.0.0.1"];
      };
      lists = [
        {
          description = "StevenBlack list";
          url = "https://raw.githubusercontent.com/StevenBlack/hosts/master/hosts";
        }
      ];
    };
  };
}
```
Note: The whole file and config repo can be seen at GitHub: https://github.com/DuckInTub/NixOS/blob/dc0f3706424342f06218cc108453490774b274c4/hosts/isak-server/configuration.nix

### Expected behaviour

pihole-ftl should be able to find and query macvendor.db

### Screenshots

_No response_

### Relevant log output
```console
2025-07-25 11:24:00.062 ERROR SQLite3: no such table: macvendor in "SELECT vendor FROM macvendor WHERE mac LIKE ?;" (1)
2025-07-25 11:24:00.062 ERROR getMACVendor("a4:5d:36:59:b7:9c") - SQL error prepare "SELECT vendor FROM macvendor WHERE mac LIKE ?;": SQL logic error
2025-07-25 11:24:00.063 ERROR SQLite3: no such table: macvendor in "SELECT vendor FROM macvendor WHERE mac LIKE ?;" (1)
2025-07-25 11:24:00.063 ERROR getMACVendor("a4:5d:36:59:b7:9c") - SQL error prepare "SELECT vendor FROM macvendor WHERE mac LIKE ?;": SQL logic error
2025-07-25 11:25:00.094 ERROR SQLite3: no such table: macvendor in "SELECT vendor FROM macvendor WHERE mac LIKE ?;" (1)
2025-07-25 11:25:00.094 ERROR getMACVendor("a4:5d:36:59:b7:9c") - SQL error prepare "SELECT vendor FROM macvendor WHERE mac LIKE ?;": SQL logic error
2025-07-25 11:25:00.096 ERROR SQLite3: no such table: macvendor in "SELECT vendor FROM macvendor WHERE mac LIKE ?;" (1)
```
### Additional context

The relevant log can be seen by going to `http://<your-pihole-ip>/taillog?file=ftl` or
reading from `/var/log/pihole/FTL.log`.

When investigating the issue, I ran:
```
$ sudo pihole-FTL --config | grep db
files.database = /var/lib/pihole/pihole-FTL.db
files.gravity = /var/lib/pihole/gravity.db
files.macvendor = /var/lib/pihole/gravity.db
```
Which shows that `files.macvendor` is seemingly incorrectly pointed at `/var/lib/pihole/gravity.db`.
This seems to originate from a possible typo in the package declaration at https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/networking/pihole-ftl.nix.

Where line 258 seemingly contains a typo that mistakenly points `files.macvendor` to `/varlib/pihole/gravity.db`.
```nix
        files = {
          database = "${cfg.stateDirectory}/pihole-FTL.db";
          gravity = "${cfg.stateDirectory}/gravity.db";
          macvendor = "${cfg.stateDirectory}/gravity.db";
          log.ftl = "${cfg.logDirectory}/FTL.log";
          log.dnsmasq = "${cfg.logDirectory}/pihole.log";
          log.webserver = "${cfg.logDirectory}/webserver.log";
        };
```
# IMPORTANT: Temporary fix
Generate macvendor.db using https://github.com/pi-hole/FTL/blob/master/tools/macvendor.py and place that file into `/var/lib/pihole/`.
Then use `lib.mkForce` to set `files.macvendor = "/var/lib/pihole/macvendor.db"` using something like:
```nix
{
...
  services = {
    pihole-ftl = {
      enable = true;
      settings = {
        dns.upstreams = ["1.1.1.1" "1.0.0.1"];
        files.macvendor = lib.mkForce "/var/lib/pihole/macvendor.db";
      };
      lists = [
        {
          description = "StevenBlack list";
          url = "https://raw.githubusercontent.com/StevenBlack/hosts/master/hosts";
        }
      ];
    };
  }
...
}
```
This, after possibly restarting, seems to fix the issue.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.39, NixOS, 25.11 (Xantusia), 25.11.20250723.fc02ee7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/8797hshpb8qqgfqnyqm8af2rd17lhrva-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/428282
