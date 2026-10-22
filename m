From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: use cargoHash from finalAttrs
Date: Thu, 22 Oct 2026 09:49:31 +0000
Message-ID: <472287.rc4346875079@nixpkgs.nixlore.dev>
In-Reply-To: <472287.rc2957397851@nixpkgs.nixlore.dev>
References: <472287@nixpkgs.nixlore.dev> <472287.rc2957397851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472287#discussion_r4346875079
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix

Now I know what you mean.

It depends on the design decisions of the result package's `<pkg>.overrideAttrs` interface.
- If we intended to override `cargoDeps.name`, it's sensible to add `cargoDepsName` into `excludeDrvArgNames`.
- If we intended to make the attribute `cargoDepsName` overridable, we should not excluded, but reference the main package's `finalAttrs.cargoDepsName` in `cargoDeps`'s definition.

Either way, such decisions are out of scope for this PR, and it should be implemented in its own PR instead.
