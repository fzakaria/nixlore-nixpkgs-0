From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotenvx: 2.33.0 -> 2.38.0
Date: Mon, 19 Oct 2026 09:12:53 +0000
Message-ID: <575858.c6263767138@nixpkgs.nixlore.dev>
In-Reply-To: <575858@nixpkgs.nixlore.dev>
References: <575858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575858#issuecomment-6263767138
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looking at 2.33.0 => 2.38.0 ([compare](https://github.com/dotenvx/dotenvx/compare/v2.33.0...v2.38.0)) before this goes out through nixpkgs. @motdotla, three questions on key custody:
>
>     1. [PR 1008](https://github.com/dotenvx/dotenvx/pull/1008) (2.34.0) removes `lock up` / `lock down` and the code that unwrapped passphrase-protected `locked:<public key>:<payload>` private keys. I can't find any handling of `locked:` values left in 2.38.0, `@dotenvx/providers` 0.3.8 or `@dotenvx/primitives` 3.3.1. For someone who already used `lock up`, is the expected step to run `lock down` on 2.33.0 before upgrading?
>
>     2. [PR 1028](https://github.com/dotenvx/dotenvx/pull/1028) (2.38.0) makes `selectKeyStorage` return `file` when `CI` is set, `--no-create` is passed, or stdin or stderr is not a TTY. In 2.33.0 that same early return used the OS secret store whenever native custody was enabled, which requires a supported platform, `CI` unset, and no `DOTENVX_NO_NATIVE=true`. So for non-interactive runs outside `CI`, a new private key that previously went to the OS secret store is now written to `.env.keys`. Is that the intended default for scripts? Keys that already live in `.env.keys`, the OS secret store, Armor, 1Password or Bitwarden are still resolved.
>
>     3. 2.34.0 moved key lookup into `@dotenvx/providers`, which the 2.38.0 lockfile pins at 0.3.8 (published 2026-10-15, npm `gitHead` `5e3bec74371bad69def005f8f5a6aad9c1f616a6`). The npm metadata has no `repository` field and I couldn't find a matching public repo or tag. Where is the source for that version, so I can review it alongside this bump?
>
>
> --
>
> FYI tagging for visibility/advice: @natsukium @drupol

Why is this comment relevant in this simple bump PR ?
