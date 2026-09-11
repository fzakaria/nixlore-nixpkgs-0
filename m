From: "nolith" <nolith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust/hooks: remap build dir to /build on Darwin
Date: Fri, 11 Sep 2026 05:53:06 +0000
Message-ID: <561970.c5630124885@nixpkgs.nixlore.dev>
In-Reply-To: <561970@nixpkgs.nixlore.dev>
References: <561970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561970#issuecomment-5630124885
X-GitHub-Login: nolith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note to myself (and reviewers)

`nixpkgs-review` here is unblund and tries to rebuild 5000+ packages on darwin, I'm testing it with

```bash
nix run -f . nixpkgs-review -- pr 561970 --systems aarch64-darwin \
  -p hexyl \                                          # buildRustPackage, the original evidence
  -p python3Packages.pydantic-core \                  # maturinBuildHook + cargoSetupHook, no buildRustPackage
  -p tests.rust-hooks.cargoSetupHookRemapBuildDir \   # the new test
  -p cargo                                            # toolchain built with the hook itself
```
