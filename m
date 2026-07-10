From: "andreyfedoseev" <andreyfedoseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: peertube: cannot install plugins, missing pnpm
Date: Fri, 10 Jul 2026 10:01:24 +0000
Message-ID: <522392.c4934192785@nixpkgs.nixlore.dev>
In-Reply-To: <522392@nixpkgs.nixlore.dev>
References: <522392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/522392#issuecomment-4934192785
X-GitHub-Login: andreyfedoseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Currently adding this works for me as a workaround:

Even with the workaround it doesn't work because `pnpm` tries to make a folder inside nix store.

```
ENOENT  ENOENT: no such file or directory, mkdir '/nix/store/aksl2jdy1dpb4f43lcw0ywpgbzxzr4f8-peertube-8.2.2/.local'

pnpm: ENOENT: no such file or directory, mkdir '/nix/store/aksl2jdy1dpb4f43lcw0ywpgbzxzr4f8-peertube-8.2.2/.local'
    at async Object.mkdir (node:internal/fs/promises:859:10)
    at async createNewStoreController (/nix/store/rs8pq0b8lxk64gpz5hh8cpkv942zb2wx-pnpm-10.34.0/libexec/pnpm/dist/pnpm.cjs:106953:7)
    at async installDeps (/nix/store/rs8pq0b8lxk64gpz5hh8cpkv942zb2wx-pnpm-10.34.0/libexec/pnpm/dist/pnpm.cjs:165762:21)
    at async /nix/store/rs8pq0b8lxk64gpz5hh8cpkv942zb2wx-pnpm-10.34.0/libexec/pnpm/dist/pnpm.cjs:202709:23
    at async main (/nix/store/rs8pq0b8lxk64gpz5hh8cpkv942zb2wx-pnpm-10.34.0/libexec/pnpm/dist/pnpm.cjs:202667:34)
    at async runPnpm (/nix/store/rs8pq0b8lxk64gpz5hh8cpkv942zb2wx-pnpm-10.34.0/libexec/pnpm/dist/pnpm.cjs:203032:5)
    at async /nix/store/rs8pq0b8lxk64gpz5hh8cpkv942zb2wx-pnpm-10.34.0/libexec/pnpm/dist/pnpm.cjs:203024:7
```
