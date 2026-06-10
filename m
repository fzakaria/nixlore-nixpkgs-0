From: "Congee" <Congee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchPnpmDeps: pnpm 11 build spams logs on darwin and gets SIGKILL on GHA runners
Date: Wed, 10 Jun 2026 00:21:18 +0000
Message-ID: <525627.c4665283909@nixpkgs.nixlore.dev>
In-Reply-To: <525627@nixpkgs.nixlore.dev>
References: <525627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525627#issuecomment-4665283909
X-GitHub-Login: Congee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Root cause is the **nixpkgs build of `nodejs_24` 24.15.0** on aarch64-darwin, not pnpm: fd tracking in `worker_threads` is broken, so any worker doing fs work spams these warnings. A bare worker importing 800 ESM modules triggers 1601 warnings; yarn 4 triggers it too. Official nodejs.org 24.15.0, nixpkgs `nodejs_22`/`nodejs_26`, and nixpkgs `nodejs_24` 24.16.0 (nixos-25.11) are all clean.

#522655 (24.15.0 → 24.16.0, in staging) fixes it once it reaches master. Meanwhile, a simpler workaround than patching `trackUnmanagedFds`:

```nix
pnpm = pkgs.pnpm_11.override { nodejs-slim = pkgs.nodejs-slim_latest; };
```
