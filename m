From: "jeanlucthumm" <jeanlucthumm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: programs.gnupg.agent.settings: boolean flags render as invalid gpg-agent.conf
Date: Sun, 08 Feb 2026 20:19:35 +0000
Message-ID: <488446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488446
X-GitHub-Login: jeanlucthumm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

`programs.gnupg.agent.settings` accepts boolean values (e.g., `disable-scdaemon = true;`) but renders them as `disable-scdaemon true` in `/etc/gnupg/gpg-agent.conf`. gpg-agent does not accept arguments for flag-style options — it expects bare `disable-scdaemon` on a line by itself. This crashes gpg-agent on startup.

## Steps to reproduce

```nix
programs.gnupg.agent = {
  enable = true;
  settings = {
    disable-scdaemon = true;
  };
};
```

## Expected behavior

`/etc/gnupg/gpg-agent.conf` contains:
```
disable-scdaemon
```

## Actual behavior

`/etc/gnupg/gpg-agent.conf` contains:
```
disable-scdaemon true
```

gpg-agent fails on startup:
```
gpg-agent[48772]: /etc/gnupg/gpg-agent.conf:2: argument not expected
```

## Root cause

The settings format uses `lib.generators.mkKeyValueDefault { } " "` which renders booleans as their string representation. gpg-agent.conf flag options don't take values.

## Workaround

`disable-scdaemon = "";` renders as bare `disable-scdaemon` and works.

## Related

- #271436 — filed as a docs issue for the same underlying problem

---
GitHub: https://github.com/NixOS/nixpkgs/issues/488446
