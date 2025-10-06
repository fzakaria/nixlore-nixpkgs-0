From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {libsForQt5.rlottie-qml,lomiri.teleports}: Fix dependency on rlottie being built via CMake
Date: Mon, 06 Oct 2025 05:54:30 +0000
Message-ID: <448838.c3370020582@nixpkgs.nixlore.dev>
In-Reply-To: <448838@nixpkgs.nixlore.dev>
References: <448838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448838#issuecomment-3370020582
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ### `x86_64-darwin` (sandbox = true)
> ❌ 2 packages failed to build:
> 
> 
> ### `aarch64-darwin` (sandbox = true)
> ❌ 2 packages failed to build:

```
error: derivation '/nix/store/3c86f4jxs5p6hypwbyhs848vvvrsiinf-rlottie-qml-0-unstable-2021-05-03.drv' specifies a sandbox profile, but this is only allowed when 'sandbox' is 'relaxed'
```

Ah yes. The sandbox profile. That I'm placing upon that derivation. That one. *Riiiiight*.

I'm just gonna disregard those failures, since they seem like nonsense to me.

(you prolly shouldn't force-enable the full sandbox, there are reasons why we default to `relaxed` when using Nix on Darwin)
