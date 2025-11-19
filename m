From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] antigravity: 1.11.3-6583016683339776 -> 1.11.3
Date: Wed, 19 Nov 2025 16:21:45 +0000
Message-ID: <463071.r3483659077@nixpkgs.nixlore.dev>
In-Reply-To: <463071@nixpkgs.nixlore.dev>
References: <463071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463071#pullrequestreview-3483659077
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

After checking it again, it stopped working:

```
❯ nix run --impure 'github:xiaoxiangmoe/nixpkgs/antigravity#antigravity'
error: builder for '/nix/store/s2ssbck8vd9f3mlkzv97pkvc89a919sp-antigravity-1.11.3.drv' failed with exit code 2;
       last 11 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/wrd1w1c80lb48z1wm0d74mksqbxq79wa-Antigravity.tar.gz
       > source root is Antigravity
       > setting SOURCE_DATE_EPOCH to timestamp 1763519312 of file "Antigravity/vk_swiftshader_icd.json"
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: glibPreInstallPhase
       > Running phase: glibPreInstallPhase
       > Running phase: glibPreInstallPhase
       > Running phase: installPhase
       > sed: can't read /nix/store/g6nvrj6zavb594dgalypnsdk7150gkld-antigravity-1.11.3/bin/agy: No such file or directory
       For full logs, run:
         nix log /nix/store/s2ssbck8vd9f3mlkzv97pkvc89a919sp-antigravity-1.11.3.drv

❯ ls -la /nix/store/g6nvrj6zavb594dgalypnsdk7150gkld-antigravity-1.11.3/bin/                                                                      
total 12
drwxr-xr-x 2 nixbld1 nixbld 4096 Nov 19 17:20 .
drwxr-xr-x 5 nixbld1 nixbld 4096 Nov 19 17:20 ..
lrwxrwxrwx 1 nixbld1 nixbld   86 Nov 19 17:20 agy -> /nix/store/g6nvrj6zavb594dgalypnsdk7150gkld-antigravity-1.11.3/lib/antigravity/bin/agy

❯ stat /nix/store/g6nvrj6zavb594dgalypnsdk7150gkld-antigravity-1.11.3/lib/antigravity/bin/agy                                                                                      
stat: cannot statx '/nix/store/g6nvrj6zavb594dgalypnsdk7150gkld-antigravity-1.11.3/lib/antigravity/bin/agy': No such file or directory
```

Can you please keep PRs more focused?

I think that antigravity should be the primary executable, agy should be secondary (alias).

PS. You should read [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md?rgh-link-date=2025-11-19T02%3A59%3A20Z), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md?rgh-link-date=2025-11-19T02%3A59%3A20Z), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md?rgh-link-date=2025-11-19T02%3A59%3A20Z). I believe it's a necessary step for your changes to be merged.
