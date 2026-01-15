From: "CathalMullan" <CathalMullan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gungraun-runner: init at 0.17.0
Date: Thu, 15 Jan 2026 11:15:14 +0000
Message-ID: <480112.c3754232764@nixpkgs.nixlore.dev>
In-Reply-To: <480112@nixpkgs.nixlore.dev>
References: <480112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480112#issuecomment-3754232764
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> actually the version flag doesnt work...

It doesn't actually have a version flag. It's not really a CLI that's meant to be used directly.

```bash
> gungraun-runner -v
gungraun_runner: Error: No version information found for gungraun but gungraun-runner (0.17.0) is >= '0.3.0'. 
Please update gungraun to '0.17.0' in your Cargo.toml file
```

The above error is just that it's not been used correctly. It expects the first arg to be the library version of gungraun in use.

https://github.com/gungraun/gungraun/blob/v0.17.0/gungraun-runner/src/runner/mod.rs#L109

You can get it to print its version, but only through a `cargo bench` target.

```bash
> cargo bench --bench gungraun -- --version
gungraun-runner 0.17.0
```
