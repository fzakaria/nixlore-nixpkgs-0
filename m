From: "tomalexander" <tomalexander@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: minimal-bootstrap references a file that no longer exists.
Date: Tue, 14 Jul 2026 17:01:32 +0000
Message-ID: <541875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/541875
X-GitHub-Login: tomalexander
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

During my builds, I am hitting:
```
downloading 'https://gitlab.com/janneke/mes/-/raw/c837abed8edb341d4e56913729fbe9803b4de47c/lib/math/ldexpl.c'...
error: Cannot build '/nix/store/nhly78yfmvbgywy8vp3wf0xxaly88jf2-ldexpl.c.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/4f4f96dvz5w2lcn0czbc2sh76bvs4291-ldexpl.c
       Last 4 log lines:
       > error:
       >        … writing file "/nix/store/4f4f96dvz5w2lcn0czbc2sh76bvs4291-ldexpl.c"
       >
       >        error: unable to download 'https://gitlab.com/janneke/mes/-/raw/c837abed8edb341d4e56913729fbe9803b4de47c/lib/math/ldexpl.c': HTTP error 404
```

Looking at the git history in nixpkgs:

df2326d689aade5dbda07b87528fe42d1a7fe1cc vendored that file into nixpkgs in Feb 2026

2351a8df54be7484c7da7f6fbe1f24ac1db7a0e4 in May 2026 added the `fetchurl` call back in (but didn't remove the copy of `ldexpl.c` from nixpkgs?)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/541875
