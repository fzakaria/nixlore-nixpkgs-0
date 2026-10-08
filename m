From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: authelia: build error due to hash mismatch
Date: Thu, 08 Oct 2026 23:11:13 +0000
Message-ID: <571789.c6070866456@nixpkgs.nixlore.dev>
In-Reply-To: <571789@nixpkgs.nixlore.dev>
References: <571789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/571789#issuecomment-6070866456
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also running into this. First hint is the size difference in the generated deps:

```
± l /nix/store/x8cwd6d0sbwn9dqinhxnl0i4586psn7s-authelia-web-pnpm-deps /nix/store/ywlwsd8c7cpqvwcnq0hsnsg2qzqxhx68-authelia-web-pnpm-deps
/nix/store/x8cwd6d0sbwn9dqinhxnl0i4586psn7s-authelia-web-pnpm-deps:
total 466M
dr-xr-xr-x     2 root root   4.0K Jan  1  1970 .
drwxrwxr-t 56370 root nixbld 4.0K Oct  9 00:44 ..
-r--r--r--     1 root root      2 Jan  1  1970 .fetcher-version
-r--r--r--     1 root root   466M Jan  1  1970 pnpm-store.tar.zst

/nix/store/ywlwsd8c7cpqvwcnq0hsnsg2qzqxhx68-authelia-web-pnpm-deps:
total 81M
dr-xr-xr-x     2 root root   4.0K Jan  1  1970 .
drwxrwxr-t 56370 root nixbld 4.0K Oct  9 00:44 ..
-r--r--r--     1 root root      2 Jan  1  1970 .fetcher-version
-r--r--r--     1 root root    81M Jan  1  1970 pnpm-store.tar.zst
```

After unpacking the respective pnpm-store.tar.zst files, the new version shows a strict reduction in files. No additions, no changes (except to the index file).

So maybe it's just in some pnpm behavior change after all? The authelia web app still builds ..
