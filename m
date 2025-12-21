From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: use cargoHash from finalAttrs
Date: Sun, 21 Dec 2025 06:36:22 +0000
Message-ID: <472287.c3678516073@nixpkgs.nixlore.dev>
In-Reply-To: <472287@nixpkgs.nixlore.dev>
References: <472287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472287#issuecomment-3678516073
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The GitHub UI refuses to let me comment on some non-changing code sections, so I'll explain it here:

Here is the initial definition of `cargoDeps`:

https://github.com/NixOS/nixpkgs/blob/cdb722fa01b243c104b74efcb896462d218ff8d7/pkgs/build-support/rust/build-rust-package/default.nix#L104-L130

The expresions after each `if` are the conditions, and the expressions after each `then` and the final `else` are the candidates of `cargoDeps` value.

It is totally fine to reference `finalAttrs` when defining the candidates. The tricky part is when we reference `finalAttrs` in the condition, as it will switch the candidates based on `finalAttrs`.

Since the choice (and switching) of candidates happens *before* the overriding (tricky, but it's how `finalAttrs` works), The overriding applied to `cargoDeps` will apply to the final selected candidate. As different candidates offer different override interfaces, the overriding could fail after switching.
