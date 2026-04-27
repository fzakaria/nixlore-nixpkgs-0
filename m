From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: use cargoHash from finalAttrs
Date: Mon, 27 Apr 2026 23:29:17 +0000
Message-ID: <472287.rc3150708794@nixpkgs.nixlore.dev>
In-Reply-To: <472287.rc2957397851@nixpkgs.nixlore.dev>
References: <472287@nixpkgs.nixlore.dev> <472287.rc2957397851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472287#discussion_r3150708794
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix

`excludeDrvArgNames` has nothing to do with the set pattern.

`excludeDrvArgNames` prevents an argument from being passed down automatically to `constructDrv` when taken by the derived build helper. Such an argument will still be passed to `extendDrvArgs`.

For example, when the user passes an unfixed argument set `fpArgs` to the derived build helper, the following Nix expression forms the new unfixed argument set@ passing to `constructDrv`:

```nix
finalAttrs:
let
  args = fpArgs finalAttrs;
in
removeAttrs args excludeDrvArgNames
// extendDrvArgs finalAttrs args
```
