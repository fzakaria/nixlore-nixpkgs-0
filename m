From: "dmytro-GL" <dmytro-GL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: opensnitch: default value for services.opensnitch.settings.Rules.Path
Date: Mon, 19 Jan 2026 13:07:02 +0000
Message-ID: <481628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481628
X-GitHub-Login: dmytro-GL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per the documentation [[1]](https://github.com/NixOS/nixpkgs/blob/25.11/nixos/modules/services/security/opensnitch.nix#L42-L48) [[2]](https://github.com/NixOS/nixpkgs/blob/25.11/nixos/modules/services/security/opensnitch.nix#L173-L179) the rules are supposed to be stored under /var/lib/opensnitch/rules by default, but that doesn't appear to be the case.

configuration.nix:
```
services.opensnitch = {
  enable = true;
};
```
```
$ nixos-option -r services.opensnitch.settings.Rules.Path
services.opensnitch.settings.Rules.Path = "/etc/opensnitchd/rules/";
```

The real default value appears to be taken from the upstream's default-config.json, which was changed a while ago: https://github.com/evilsocket/opensnitch/commit/1e6d2d464b4663cc73b55c470efe0a3b2eb982c3#diff-8d22621e0fd3d346e413d3dcad3b537dc0075138dfa97a073faf8a2bf2f2cbdaR23

@onny

---
GitHub: https://github.com/NixOS/nixpkgs/issues/481628
