From: "5huanghuai" <5huanghuai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] deepseek-harness: init at 0.1.0-rc.5
Date: Sat, 15 Aug 2026 06:13:34 +0000
Message-ID: <552467.c5300888771@nixpkgs.nixlore.dev>
In-Reply-To: <552467@nixpkgs.nixlore.dev>
References: <552467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552467#issuecomment-5300888771
X-GitHub-Login: 5huanghuai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried building on aarch64-darwin (macOS Apple Silicon) — it's currently blocked by `meta.platforms = [ "x86_64-linux" ]`:

```
error: Refusing to evaluate package 'deepseek-harness-0-unstable-2026-08-13'
       because it is not available on the requested hostPlatform:
         hostPlatform.system = "aarch64-darwin"
         package.meta.platforms = [ "x86_64-linux" ]
```

The `native/landlock-run` build (musl-gcc) is Linux-only, but the core `dsh` is pure TypeScript — is there any plan to make it build on darwin with that native part conditionally disabled? Lots of macOS Nix users (nix-darwin + home-manager) would want this.
