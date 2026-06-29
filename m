From: "Vinnl" <Vinnl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Multiple packages are pinned to a vulnerable version of pnpm
Date: Mon, 29 Jun 2026 11:23:36 +0000
Message-ID: <536623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536623
X-GitHub-Login: Vinnl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After an update, I'm currently getting the following on a `nixos-rebuild switch`:

```
       error: Refusing to evaluate package 'pnpm-10.29.2' in /nix/store/agyg2m8bkbcr2d5p57my3bla8794arlp-source/pkgs/development/tools/pnpm/generic.nix:164 because it is marked as insecure

       Known issues:
        - CVE-2026-48995
        - CVE-2026-50014
        - CVE-2026-50015
        - CVE-2026-50016
        - CVE-2026-50017
        - CVE-2026-50573
        - CVE-2026-55699
```

Apparently that comes from my having `signal-desktop` installed, which was pinned to this version of pnpm alongside a whole host of other packages in https://github.com/NixOS/nixpkgs/pull/497702.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/536623
