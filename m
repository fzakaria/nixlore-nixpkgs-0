From: "djds" <djds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/auditd: line 2 of filter.conf exceeds 160 column hard limit
Date: Tue, 09 Dec 2025 00:07:45 +0000
Message-ID: <469127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469127
X-GitHub-Login: djds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Line 2 of `/etc/audit/plugins.d/filter.conf` exceeds the hardcoded limit of 160 columns due to the absolute path in the Nix store.

https://github.com/NixOS/nixpkgs/blob/f61125a668a320878494449750330ca58b78c557/nixos/modules/security/auditd.nix#L166

### Steps to reproduce

```
Dec 05 14:49:19 ${hostname} systemd[1]: Starting Security Audit Logging Service...
Dec 05 14:49:20 ${hostname} auditd[1680]: Skipping line 2 in filter.conf: too long
Dec 05 14:49:20 ${hostname} auditd[1680]: No plugins found, not dispatching events
Dec 05 14:49:20 ${hostname} auditd[1680]: Init complete, auditd 4.1.3 listening for events (startup state nochange)
```

```sh
awk 'NR==2 {print NR, $0}' /etc/audit/plugins.d/filter.conf
2 args = allowlist /etc/audit/audisp-filter.conf /nix/store/8xqp548q4a2gqyf5xkmv5023blyd3wxz-audit-4.1.2-unstable-2025-09-06-bin/bin/audisp-syslog LOG_USER LOG_INFO interpret
```

```man
AUDITD.CONF(5)                              System Administration Utilities                             AUDITD.CONF(5)

NAME
       auditd.conf - audit daemon configuration file

DESCRIPTION
       The  file  /etc/audit/auditd.conf  contains  configuration  information specific to the audit daemon. Each line
       should contain one configuration keyword, an equal sign, and then followed by appropriate configuration  infor‐
       mation.  All option names and values are case insensitive. The keywords recognized are listed and described be‐
       low. Each line should be limited to 160 characters or the line will be skipped. You may  add  comments  to  the
       file by starting the line with a '#' character.
```

### Expected behaviour

Default `filter.conf` works with Linux `auditd`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/469127
