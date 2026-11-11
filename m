From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfait: init at 1.2.1
Date: Wed, 11 Nov 2026 01:01:46 +0000
Message-ID: <481455.rc4532574980@nixpkgs.nixlore.dev>
In-Reply-To: <481455.rc4517696268@nixpkgs.nixlore.dev>
References: <481455@nixpkgs.nixlore.dev> <481455.rc4517696268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481455#discussion_r4532574980
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cf/cfait/package.nix b/pkgs/by-name/cf/cfait/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +
> +  meta = {
> +    description = "CalDAV task manager for power users";
> +    homepage = "https://codeberg.org/trougnouf/cfait";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ geoffreyfrogeye ];
> +    mainProgram = "cfait";
> +    platforms = lib.platforms.all;

The platforms for `buildRustPackage` defaults to this:
https://github.com/NixOS/nixpkgs/blob/d63b1e3ef5f5f1d713c68abc68a8b03ca3dfb813/pkgs/build-support/rust/build-rust-package/default.nix#L173-L177

There is a difference between the default and `lib.platforms.unix`, because Rust supports non-unix targets.

```nix
nix-repl> builtins.filter (x: !(builtins.elem x lib.platforms.unix)) legacyPackages.x86_64-linux.cfait.meta.platforms
[
  "i686-windows"
  "x86_64-windows"
  "riscv32-none"
  "wasm32-wasip1"
]
```
`cfait` does provide binaries for Windows, with the upstream release build config targeting `x86_64-pc-windows-gnu`.

So perhaps `meta.platforms = lib.platforms.unix ++ lib.platforms.windows;` is more appropriate.
