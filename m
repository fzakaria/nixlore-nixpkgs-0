From: "pan93412" <pan93412@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_24: skip tests failing on Darwin
Date: Thu, 28 May 2026 08:33:19 +0000
Message-ID: <520558.c4562161203@nixpkgs.nixlore.dev>
In-Reply-To: <520558@nixpkgs.nixlore.dev>
References: <520558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520558#issuecomment-4562161203
X-GitHub-Login: pan93412
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like this failed test makes pnpm (v10, v11) work poorly. It outputs a lot of such errors:

- `(node:47568) Warning: File descriptor 47 closed but not opened in unmanaged mode`
- `Assertion failed: (errno == EINTR), function uv__io_poll, file kqueue.c, line 279.` (when installation is completed, and Node.js will be crashed)
```
$ pnpm install next

<omitted>
(node:69777) Warning: File descriptor 55 closed but not opened in unmanaged mode
(node:69777) Warning: File descriptor 55 opened in unmanaged mode twice
(node:69777) Warning: File descriptor 55 closed but not opened in unmanaged mode
(node:69777) Warning: File descriptor 55 opened in unmanaged mode twice
(node:69777) Warning: File descriptor 55 closed but not opened in unmanaged mode
(node:69777) Warning: File descriptor 55 opened in unmanaged mode twice
(node:69777) Warning: File descriptor 55 closed but not opened in unmanaged mode
(node:69777) Warning: File descriptor 55 opened in unmanaged mode twice
(node:69777) Warning: File descriptor 55 closed but not opened in unmanaged mode
(node:69777) Warning: File descriptor 55 opened in unmanaged mode twice
(node:69777) Warning: File descriptor 55 closed but not opened in unmanaged mode
(node:69777) Warning: File descriptor 55 opened in unmanaged mode twice
(node:69777) Warning: File descriptor 55 closed but not opened in unmanaged mode
(node:69777) Warning: File descriptor 55 opened in unmanaged mode twice
(node:69777) Warning: File descriptor 55 closed but not opened in unmanaged mode
(node:69777) Warning: File descriptor 55 opened in unmanaged mode twice
(node:69777) Warning: File descriptor 55 closed but not opened in unmanaged mode
(node:69777) Warning: File descriptor 55 opened in unmanaged mode twice
(node:69777) Warning: File descriptor 55 closed but not opened in unmanaged mode
(node:69777) Warning: File descriptor 55 opened in unmanaged mode twice
(node:69777) Warning: File descriptor 55 closed but not opened in unmanaged mode
(node:69777) Warning: File descriptor 55 opened in unmanaged mode twice
(node:69777) Warning: File descriptor 55 closed but not opened in unmanaged mode
(node:69777) Warning: File descriptor 55 opened in unmanaged mode twice
(node:69777) Warning: File descriptor 55 closed but not opened in unmanaged mode
(node:69777) Warning: File descriptor 55 opened in unmanaged mode twice
(node:69777) Warning: File descriptor 55 closed but not opened in unmanaged mode
(node:69777) Warning: File descriptor 55 opened in unmanaged mode twice
(node:69777) Warning: File descriptor 55 closed but not opened in unmanaged mode
(node:69777) Warning: File descriptor 55 opened in unmanaged mode twice
(node:69777) Warning: File descriptor 55 closed but not opened in unmanaged mode
(node:69777) Warning: File descriptor 55 opened in unmanaged mode twice
(node:69777) Warning: File descriptor 55 closed but not opened in unmanaged mode
(node:69777) Warning: File descriptor 55 opened in unmanaged mode twice
(node:69777) Warning: File descriptor 55 closed but not opened in unmanaged mode
(node:69777) Warning: File descriptor 55 opened in unmanaged mode twice
(node:69777) Warning: File descriptor 55 closed but not opened in unmanaged mode
(node:69777) Warning: File descriptor 55 opened in unmanaged mode twice
(node:69777) Warning: File descriptor 55 closed but not opened in unmanaged mode
(node:69777) Warning: File descriptor 55 opened in unmanaged mode twice
(node:69777) Warning: File descriptor 55 closed but not opened in unmanaged mode
(node:69777) Warning: File descriptor 55 opened in unmanaged mode twice
(node:69777) Warning: File descriptor 55 closed but not opened in unmanaged mode
(node:69777) Warning: File descriptor 55 opened in unmanaged mode twice
(node:69777) Warning: File descriptor 55 closed but not opened in unmanaged mode
(node:69777) Warning: File descriptor 55 opened in unmanaged mode twice
(node:69777) Warning: File descriptor 55 closed but not opened in unmanaged mode
(node:69777) Warning: File descriptor 55 opened in unmanaged mode twice
(node:69777) Warning: File descriptor 55 closed but not opened in unmanaged mode
(node:69777) Warning: File descriptor 55 opened in unmanaged mode twice
(node:69777) Warning: File descriptor 55 closed but not opened in unmanaged mode
(node:69777) Warning: File descriptor 55 opened in unmanaged mode twice
(node:69777) Warning: File descriptor 55 closed but not opened in unmanaged mode
(node:69777) Warning: File descriptor 55 opened in unmanaged mode twice
(node:69777) Warning: File descriptor 55 closed but not opened in unmanaged mode
(node:69777) Warning: File descriptor 55 opened in unmanaged mode twice
(node:69777) Warning: File descriptor 55 closed but not opened in unmanaged mode
(node:69777) Warning: File descriptor 55 opened in unmanaged mode twice
(node:69777) Warning: File descriptor 55 closed but not opened in unmanaged mode
(node:69777) Warning: File descriptor 55 opened in unmanaged mode twice
(node:69777) Warning: File descriptor 55 closed but not opened in unmanaged mode
(node:69777) Warning: File descriptor 55 opened in unmanaged mode twice
(node:69777) Warning: File descriptor 55 closed but not opened in unmanaged mode
(node:69777) Warning: File descriptor 55 opened in unmanaged mode twice
(node:69777) Warning: File descriptor 55 closed but not opened in unmanaged mode
(node:69777) Warning: File descriptor 55 opened in unmanaged mode twice
(node:69777) Warning: File descriptor 55 closed but not opened in unmanaged mode
(node:69777) Warning: File descriptor 55 opened in unmanaged mode twice
(node:69777) Warning: File descriptor 55 closed but not opened in unmanaged mode
(node:69777) Warning: File descriptor 55 opened in unmanaged mode twice
(node:69777) Warning: File descriptor 55 closed but not opened in unmanaged mode
(node:69777) Warning: File descriptor 55 opened in unmanaged mode twice
(node:69777) Warning: File descriptor 55 closed but not opened in unmanaged mode
(node:69777) Warning: File descriptor 55 opened in unmanaged mode twice
(node:69777) Warning: File descriptor 55 closed but not opened in unmanaged mode
(node:69777) Warning: File descriptor 55 opened in unmanaged mode twice
(node:69777) Warning: File descriptor 55 closed but not opened in unmanaged mode
(node:69777) Warning: File descriptor 55 opened in unmanaged mode twice
(node:69777) Warning: File descriptor 55 closed but not opened in unmanaged mode
(node:69777) Warning: File descriptor 55 opened in unmanaged mode twice
(node:69777) Warning: File descriptor 55 closed but not opened in unmanaged mode
(node:69777) Warning: File descriptor 55 opened in unmanaged mode twice
(node:69777) Warning: File descriptor 55 closed but not opened in unmanaged mode
(node:69777) Warning: File descriptor 55 opened in unmanaged mode twice
(node:69777) Warning: File descriptor 55 closed but not opened in unmanaged mode
(node:69777) Warning: File descriptor 55 opened in unmanaged mode twice
(node:69777) Warning: File descriptor 55 closed but not opened in unmanaged mode
(node:69777) Warning: File descriptor 55 opened in unmanaged mode twice
(node:69777) Warning: File descriptor 55 closed but not opened in unmanaged mode
(node:69777) Warning: File descriptor 55 opened in unmanaged mode twice
(node:69777) Warning: File descriptor 55 closed but not opened in unmanaged mode
(node:69777) Warning: File descriptor 55 opened in unmanaged mode twice
(node:69777) Warning: File descriptor 55 closed but not opened in unmanaged mode
(node:69777) Warning: File descriptor 55 opened in unmanaged mode twice
(node:69777) Warning: File descriptor 55 closed but not opened in unmanaged mode
(node:69777) Warning: File descriptor 55 opened in unmanaged mode twice
(node:69777) Warning: File descriptor 55 closed but not opened in unmanaged mode
(node:69777) Warning: File descriptor 55 opened in unmanaged mode twice
(node:69777) Warning: File descriptor 55 closed but not opened in unmanaged mode
(node:69777) Warning: File descriptor 55 opened in unmanaged mode twice
(node:69777) Warning: File descriptor 55 closed but not opened in unmanaged mode
(node:69777) Warning: File descriptor 55 opened in unmanaged mode twice
(node:69777) Warning: File descriptor 55 closed but not opened in unmanaged mode
(node:69777) Warning: File descriptor 55 opened in unmanaged mode twice
(node:69777) Warning: File descriptor 55 closed but not opened in unmanaged mode
(node:69777) Warning: File descriptor 55 opened in unmanaged mode twice
(node:69777) Warning: File descriptor 55 closed but not opened in unmanaged mode
(node:69777) Warning: File descriptor 55 opened in unmanaged mode twice
(node:69777) Warning: File descriptor 55 closed but not opened in unmanaged mode
(node:69777) Warning: File descriptor 55 opened in unmanaged mode twice
(node:69777) Warning: File descriptor 55 closed but not opened in unmanaged mode
(node:69777) Warning: File descriptor 55 opened in unmanaged mode twice
(node:69777) Warning: File descriptor 55 closed but not opened in unmanaged mode
(node:69777) Warning: File descriptor 55 opened in unmanaged mode twice
(node:69777) Warning: File descriptor 55 closed but not opened in unmanaged mode
(node:69777) Warning: File descriptor 55 opened in unmanaged mode twice
(node:69777) Warning: File descriptor 55 closed but not opened in unmanaged mode
(node:69777) Warning: File descriptor 55 opened in unmanaged mode twice
(node:69777) Warning: File descriptor 55 closed but not opened in unmanaged mode
(node:69777) Warning: File descriptor 55 opened in unmanaged mode twice
(node:69777) Warning: File descriptor 55 closed but not opened in unmanaged mode
(node:69777) Warning: File descriptor 55 opened in unmanaged mode twice
Progress: resolved 52, reused 16, downloaded 7, added 22, done in unmanaged mode

dependencies:
+ next 16.2.6
Assertion failed: (errno == EINTR), function uv__io_poll, file kqueue.c, line 279.
fish：作業 1「pnpm install next」因訊號 SIGABRT（中止）終止了
```
For the environment, I run `nixpkgs#nodejs` (v24.15.0) on macOS 26.5 (arm64, 25F71), with pnpm (v10.28.2; v11.4.0) distributed by corepack (`nixpkgs#corepack`, v0.35.0, also reproducible with `nixpkgs#pnpm`, v11.1.2).

I currently work around it by overriding `corepack` to use Node.js 26, FYI:
```nix
(final: prev: {
  corepack = prev.corepack.override {
    nodejs-slim = final.nodejs_26;
  };
})
```
