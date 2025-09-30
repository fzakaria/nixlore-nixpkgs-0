From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvchecker: 2.18 -> 2.19; modernize
Date: Tue, 30 Sep 2025 21:23:15 +0000
Message-ID: <444446.c3353850347@nixpkgs.nixlore.dev>
In-Reply-To: <444446@nixpkgs.nixlore.dev>
References: <444446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444446#issuecomment-3353850347
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Sigmanificient Ah. It looks like you're taking an `nvchecker` config file, and passing it to `nvfetcher`?

If so, that explains your issue. `nvfetcher` depends on `nvchecker`, but they use completely different config file formats. And when I run nvfetcher on an nvchecker config file, I get the same error you do:

```
> cat nvchecker.toml # This is valid for nvchecker, but not nvfetcher
[nvchecker]
source = "github"
github = "lilydjwg/nvchecker"

[python-toml]
source = "pypi"
pypi = "toml"

> cat nvfetcher.toml # Valid for nvfetcher, but not nvchecker
[rustdeck]
src.github = "rustdesk/rustdesk"
fetch.github = "rustdesk/rustdesk"
# Compute outputHashes for git dependencies in cargo lock
cargo_lock = ["Cargo.lock"]

> nvchecker -c nvchecker.toml # Correct config file for this program; works
[I 09-30 17:13:23.995 core:416] python-toml: updated to 0.10.2 url=https://pypi.org/project/toml/0.10.2/
[I 09-30 17:13:24.258 core:416] nvchecker: updated to 20250927.101842 revision=e9d181ee13236f734fb74f1e9890b2e5e08aae54 url=https://github.com/lilydjwg/nvchecker/commit/e9d181ee13236f734fb74f1e9890b2e5e08aae54

> nvfetcher -c nvchecker.toml # Incorrect config file for this program, seemingly what you were doing?
nvfetcher: Failed to parse config file: Decode error at '.src': Field does not exist

CallStack (from HasCallStack):
  error, called at app/Main.hs:33:15 in main:Main

> nvchecker -c nvfetcher.toml # Incorrect config file for this program
[E 09-30 17:19:16.896 core:366] rustdeck: no source specified
[E 09-30 17:19:16.896 core:448] rustdeck: no-result error="GetVersionError('no source specified')"

> nvfetcher -c nvfetcher.toml  # Correct config file for this program; works
# CheckGitHubRelease
    owner: rustdesk
    repo: rustdesk
Changes:
rustdeck: ∅ → 1.4.2
```
