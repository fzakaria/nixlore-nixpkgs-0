From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: warn for passthru.overrideModAttrs lost after overriding
Date: Thu, 28 Aug 2025 18:56:55 +0000
Message-ID: <434546.c3234606636@nixpkgs.nixlore.dev>
In-Reply-To: <434546@nixpkgs.nixlore.dev>
References: <434546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434546#issuecomment-3234606636
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you share a test case where I can see this error where I wouldn't have previously? Something I can test in `nix repl`.

Sandro demonstrated a reproducer by overriding with `{ passthru = { }; }`. A worked reproducer:

```
{ pet }:
pet.overrideAttrs {
  passthru = { };
}
```

We could compare the the error handling after #225051 (attribute missing error), #339042 (falling back to the initial value silently), and this PR (falling back to the inintial value with a warning message) with the following commands:

```sh
# After PR #225051 "buildGoModule: Fix overriding with overlay-style stdenv"
nix eval --impure --expr "((
  builtins.getFlake ''github:NixOS/nixpkgs/0d920a91a29ec8668ecbf967b485136000ad5d94''
).outputs.legacyPackages.\${builtins.currentSystem}.pet.overrideAttrs {
  passthru = { };
}).outPath"

# After PR #339042 "buildGoModule: be nicer when overrideAttrs clears passthru"
nix eval --impure --expr "((
  builtins.getFlake ''github:NixOS/nixpkgs/0e21bc6af9b313944aaca5f6e8ccbbf4a9c978f7''
).outputs.legacyPackages.\${builtins.currentSystem}.pet.overrideAttrs {
  passthru = { };
}).outPath"

# After this change
nix eval --impure --expr "((
  builtins.getFlake ''github:NixOS/nixpkgs/refs/pull/434546/head''
).outputs.legacyPackages.\${builtins.currentSystem}.pet.overrideAttrs {
  passthru = { };
}).outPath"
```
