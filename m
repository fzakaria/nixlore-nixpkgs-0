From: "nbdd0121" <nbdd0121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lib.generators.toGitINI: nested attribute using "a.b" as name is silently ignored when a.b exists
Date: Mon, 30 Nov 2026 17:22:51 +0000
Message-ID: <595677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/595677
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

toGitINI supports two forms of nesting: using "a.b" as attribute name, or have proper Nix nesting with `a.b = {}` (i.e. `a={b={};};`)

In NixOS 26.11, if both forms are present, the generated INI silently ignore the "a.b" one:
```nix
lib.generators.toGitINI {
  a.b={
    typeA=1;
  };
  "a.b"={
    typeB=1;
  };
}
```
generates:
```ini
[a "b"]
        typeA = 1
```

In NixOS 26.05, both are generated:
```ini
[a "b"]
        typeA = 1
        typeB = 1
```

This breaks my home-manager git configuration, because the home-manager modules use the `"sendemail.${mail}"` while my personal config uses `sendmail.${email}` (without quote). While I can workaround the issue, the breakage is silent so it's hard to find out what's wrong.

I think the NixOS 26.05 behaviour should be kept, because a user should not care about how modules are implemented internally, so either form should work and be merged.

Probably caused by #522818, so cc @llakala

---
GitHub: https://github.com/NixOS/nixpkgs/issues/595677
