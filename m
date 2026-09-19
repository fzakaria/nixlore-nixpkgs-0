From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/iocaine: keeps failing somehow
Date: Sat, 19 Sep 2026 01:48:38 +0000
Message-ID: <564763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564763
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When I switched from the old module to the new one, iocaine started failing without any explanation, even with `RUST_LOG=info`...

### Steps to reproduce

On nixpkgs revision b1b875982b17dabde9b4a37f3e229e74913e6db3, instead of doing the former patch (to my [nix repo](https://github.com/dtomvan/puntbestanden)), do the latter:
```patch
Commit ID: fb055bb7fde4c34e03312319dbafd13b1e8f63e9
Change ID: urmtnnwlslyzlkmkrrvsvozpsuzlpvxt
Author   : Tom Oostveen <tomoostveen.06@gmail.com> (2026-09-19 03:28:10)
Committer: Tom Oostveen <tomoostveen.06@gmail.com> (2026-09-19 03:28:13)

    chore(services-iocaine): the new module is broken somehow, don't touch it

diff --git a/modules/services/iocaine.nix b/modules/services/iocaine.nix
index d6e129517c..54a9b9f269 100644
--- a/modules/services/iocaine.nix
+++ b/modules/services/iocaine.nix
@@ -14,6 +14,7 @@
       lib,
       inputs',
       host,
+      modulesPath,
       ...
     }:
     let
@@ -25,6 +26,7 @@
     in
     {
       imports = [ inputs.nixocaine.nixosModules.default ];
+      disabledModules = [ "${modulesPath}/services/networking/iocaine.nix" ];

       networking.nftables.enable = lib.mkDefault true;

```
```patch
Commit ID: f287f2ce7f00be4b5f91b96430090432197f1251
Change ID: pylmkqwtqsonxwyvvvtlzwxmwlrwqslu
Author   : Tom Oostveen <tomoostveen.06@gmail.com> (2026-09-19 01:07:47)
Committer: Tom Oostveen <tomoostveen.06@gmail.com> (2026-09-19 03:26:32)

    fix(services-iocaine): migrate to new iocaine module

diff --git a/modules/services/blog/default.nix b/modules/services/blog/default.nix
index 6a645b5fed..66d6216358 100644
--- a/modules/services/blog/default.nix
+++ b/modules/services/blog/default.nix
@@ -165,7 +165,7 @@
 
       services.iocaine = {
         enable = true;
-        config.server.blog = {
+        settings.server.blog = {
           bind = "127.0.0.1:${toString iocainePort}";
           mode = "http";
           use = {
diff --git a/modules/services/forgejo/default.nix b/modules/services/forgejo/default.nix
index d0d8d8c548..9d16a04bbf 100644
--- a/modules/services/forgejo/default.nix
+++ b/modules/services/forgejo/default.nix
@@ -163,7 +163,7 @@
 
         services.iocaine = lib.mkIf cfg.iocaine.enable {
           enable = true;
-          config = {
+          settings = {
             handler.main.config.checks.cookie-monster.forgejo-hosts = [ cfg.domain ];
 
             server = {
diff --git a/modules/services/iocaine.nix b/modules/services/iocaine.nix
index d6e129517c..361b6f7992 100644
--- a/modules/services/iocaine.nix
+++ b/modules/services/iocaine.nix
@@ -1,4 +1,3 @@
-{ inputs, ... }:
 {
   flake-inputs.nixocaine = {
     url = "git+https://git.madhouse-project.org/iocaine/nixocaine/?ref=stable";
@@ -24,11 +23,9 @@
       };
     in
     {
-      imports = [ inputs.nixocaine.nixosModules.default ];
-
       networking.nftables.enable = lib.mkDefault true;
 
-      services.iocaine.config = {
+      services.iocaine.settings = {
         # very random, yes
         initial-seed-file = "/run/current-system/boot.json";
 
```
Optional: for debugging purposes, do `systemctl edit --runtime iocaine`, and write this snippet:
```ini
[Service]
Environment="RUST_LOG=info"
```
### Expected behaviour

Iocaine is supposed to start like it did before.

### Screenshots

_No response_

### Relevant log output
```console
Sep 18 23:58:51 commitit systemd[1]: Starting iocaine, the deadliest poison known to AI...
░░ Subject: A start job for unit iocaine.service has begun execution
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit iocaine.service has begun execution.
░░ 
░░ The job identifier is 340.
Sep 18 23:59:08 commitit systemd[1]: iocaine.service: Main process exited, code=exited, status=1/FAILURE
░░ Subject: Unit process exited
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ An ExecStart= process belonging to unit iocaine.service has exited.
░░ 
░░ The process' exit code is 'exited' and its exit status is 1.
Sep 18 23:59:08 commitit systemd[1]: iocaine.service: Failed with result 'exit-code'.
░░ Subject: Unit failed
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ The unit iocaine.service has entered the 'failed' state with result 'exit-code'.
Sep 18 23:59:08 commitit systemd[1]: Failed to start iocaine, the deadliest poison known to AI.
░░ Subject: A start job for unit iocaine.service has failed
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit iocaine.service has finished with a failure.
░░ 
░░ The job identifier is 340 and the job result is failed.
Sep 18 23:59:08 commitit systemd[1]: iocaine.service: Consumed 3.731s CPU time over 16.934s wall clock time, 277.3M memory peak, 35.5M read from disk, 4K written to disk.
```
### Additional context

Stuff I've tried:

- Getting rid of `DynamicUser`
- Switching to unix sockets instead of tcp
- Running `sudo RUST_LOG=info /nix/store/24vdba0cp2g75zdrralqv01v7kcksi1y-iocaine-3.5.1/bin/iocaine --config-path /etc/iocaine/iocaine.json start` works properly, with `iocaine.json`:

iocaine.json
```json
{
  "firewall": {
    "enable": true
  },
  "handler": {
    "main": {
      "config": {
        "checks": {
          "asn": {
            "database-path": "/var/lib/iocaine/GeoLite2-ASN.mmdb",
            "filter-aggressives": true
          },
          "cookie-monster": {
            "forgejo-challenge": "manual",
            "forgejo-hosts": [
              "git.toostveen.nl"
            ]
          },
          "custom-agents": {
            "allow": [
              "Ruby"
            ]
          },
          "disable": [
            "browser-verification"
          ],
          "enable": [
            "asn",
            "anti-robots-txt",
            "commercial-scrapers",
            "cookie-monster",
            "firefox-ai",
            "generated-urls"
          ],
          "generated-urls": {
            "identifiers": [
              "clanker-mode"
            ]
          }
        },
        "firewall": {
          "block-rule-hits": [
            "ai.robots.txt",
            "faked-browser"
          ]
        },
        "inherits": "recommended",
        "logging": {
          "classification": {
            "enable": true
          }
        },
        "sources": {
          "training-corpus": [
            "/nix/store/3cvk8x8yd1vhqjjmydmjcbj7nvaapbr9-1984_djvu.txt",
            "/nix/store/rms0z81faana9q4r42wvf81z3f8z3kys-1932-20--20Brave-20New-20World-20--20Aldous-20Huxley_djvu.txt"
          ],
          "wordlists": [
            "/nix/store/ish20y3cnmxz6y9hkphaaa9nck9ygj2c-web2"
          ]
        }
      },
      "path": "/nix/store/sm3x30wcj8d29dyzlcxg68x44gawvyd2-nam-shub-of-enki-0"
    }
  },
  "initial-seed-file": "/run/current-system/boot.json",
  "server": {
    "blog": {
      "bind": "127.0.0.1:23363",
      "mode": "http",
      "use": {
        "handler-from": "main",
        "metrics": "metrics"
      }
    },
    "default": {
      "bind": "127.0.0.1:42069",
      "mode": "http",
      "use": {
        "handler-from": "main",
        "metrics": "metrics"
      }
    },
    "metrics": {
      "bind": "0.0.0.0:42042",
      "mode": "prometheus",
      "persist-interval": "1h",
      "persist-path": "qmk-metrics.json"
    }
  }
}
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.6, NixOS, 26.11 (Zokor), 26.11pre1074753.b1b875982b17`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `not found`

### Notify maintainers

@imnotpoz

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
GitHub: https://github.com/NixOS/nixpkgs/issues/564763
