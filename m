From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hadolint: add back justStaticExecutables and fix Paths references on aarch64-darwin
Date: Sun, 07 Jun 2026 10:09:55 +0000
Message-ID: <528142.c4642164006@nixpkgs.nixlore.dev>
In-Reply-To: <528142@nixpkgs.nixlore.dev>
References: <528142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528142#issuecomment-4642164006
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 528142`
Commit: `584ff66d010725fdb4e35129f9fe11e4a510502b`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- hadolint
- haskellPackages.hadolint

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- hadolint
- haskellPackages.hadolint

---
### `x86_64-darwin`

  :white_check_mark: 2 packages built:

- hadolint
- haskellPackages.hadolint

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- hadolint (haskellPackages.hadolint)

---

Builds fine, but the difference between aarch64-darwin (1 rebuild) and the other platforms (2 rebuilds) made me realize we're holding it slightly wrong here: There is a `justStaticExecutables` call in `all-packages.nix` already, so we just need to remove the conditional there.

I pushed the relevant change.
