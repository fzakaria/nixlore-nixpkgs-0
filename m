From: "Seeker0472" <Seeker0472@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] it87: unstable-2025-12-26 -> unstable-2026-08-25
Date: Sun, 13 Sep 2026 13:45:46 +0000
Message-ID: <557115.c5653658022@nixpkgs.nixlore.dev>
In-Reply-To: <557115@nixpkgs.nixlore.dev>
References: <557115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557115#issuecomment-5653658022
X-GitHub-Login: Seeker0472
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> seems two of the builds break compared to hydra
> 
>     * https://hydra.nixos.org/build/344260014
> 
>     * https://hydra.nixos.org/build/344260232
> 
> 
> is this expected?

I believe this is because the new upstream commit uses `class_create` with a single argument, an API that only exists since Linux 6.4 ([commit](https://github.com/torvalds/linux/commit/1aaba11da9aa7d7d6b52a74d45b31cac118295a1)— the module * parameter was removed there )  On 5.10 there's additionally a duplicate static error from `DEFINE_SIMPLE_DEV_PM_OPS`.

maybe I should mark it as broken like below?

```nix
  meta = {
    # ...
    broken = lib.versionOlder kernel.version "6.4";
  };
```
