From: "ruffsl" <ruffsl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-about: 0.9.0 -> 0.9.1
Date: Mon, 06 Jul 2026 19:45:12 +0000
Message-ID: <538130.c4896952952@nixpkgs.nixlore.dev>
In-Reply-To: <538130@nixpkgs.nixlore.dev>
References: <538130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538130#issuecomment-4896952952
X-GitHub-Login: ruffsl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
         >     Finished `dev` profile [optimized + debuginfo] target(s) in 2m 34s
         >      Running `target/debug/third-party-licenses`
         > Changes in licenses detected, generating new license file...
         > Error: cargo about generate failed:
         > error: expected a table, found boolean
         >    ┌─ /build/source/about.toml:26:22
         >    │
         > 26 │ no-clearly-defined = true
         >    │                      ^^^^
         >
  Error: > 2026-07-04T06:47:46.396353884Z [ERROR] failed to deserialize config file /build/source/about.toml
         >
         > Error: command ["cargo", "run", "-p", "third-party-licenses", "--features", "desktop"] exited with code 1
         For full logs, run:
           nix log /nix/store/ynysigf1q0kzi1j5c21qn3gh8k5h8r7g-graphite-0-unstable-2026-06-23.drv
```

> https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/28697477313/job/85109586997#step:6:5191

Looks like a config migration that downstream dependencies will have to adopt if they want to continue to build agents the current cargo-about release. Doesn't seem to be a nix issue with this crate.

- https://github.com/EmbarkStudios/cargo-about/pull/306
