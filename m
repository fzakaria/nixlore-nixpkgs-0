From: "jordangarrison" <jordangarrison@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: session-desktop: crashes on startup with glibc 2.41+ (executable stack rejection)
Date: Fri, 06 Feb 2026 05:39:09 +0000
Message-ID: <487524.c3858138051@nixpkgs.nixlore.dev>
In-Reply-To: <487524@nixpkgs.nixlore.dev>
References: <487524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/487524#issuecomment-3858138051
X-GitHub-Login: jordangarrison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it looks like #487411 (1.17.8) fixes this issue.

In 1.17.8, `@signalapp/better-sqlite3` is replaced by `@signalapp/sqlcipher`, which ships prebuilt binaries with correct stack flags. All `.node` files in the 1.17.8 build have `GNU_STACK RW` (non-executable):

```
$ for f in $(find /nix/store/...-session-desktop-1.17.8 -name "*.node" -type f); do
    readelf -l "$f" 2>/dev/null | grep -A1 GNU_STACK
  done | grep -o 'RW[E ]*' | sort | uniq -c
     7 RW
```

vs 1.17.5 where `better_sqlite3.node` has `GNU_STACK RWE`, which glibc 2.41+ rejects.
