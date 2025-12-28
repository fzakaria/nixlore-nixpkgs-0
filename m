From: "feathecutie" <feathecutie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bevy_cli: init at 0.1.0-alpha.2
Date: Sun, 28 Dec 2025 14:26:39 +0000
Message-ID: <474806.c3694786047@nixpkgs.nixlore.dev>
In-Reply-To: <474806@nixpkgs.nixlore.dev>
References: <474806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474806#issuecomment-3694786047
X-GitHub-Login: feathecutie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`bevy_cli` depends on `cargo-generate` for the `new` subcommand and on `wasm-bindgen` and `wasm-opt` for the `build web` subcommand, and tries to install them via `cargo install` if they aren't available, which many users might not want (preferring the nix package instead).

We can't generally assume that these programs are already in `$PATH` when users call `bevy_cli`, so it might make sense to wrap `bevy_cli` and suffix them to `$PATH` using something like the following (requires `makeWrapper` in `nativeBuildInputs`:
```nix
postInstall = ''
  wrapProgram $out/bin/bevy --suffix PATH : ${lib.makeBinPath [ cargo-generate binaryen ]}
'';
```
[(reference for wrapProgram args)](https://nixos.org/manual/nixpkgs/stable/#fun-makeWrapper).

Sadly the specific version of `wasm-bindgen` required is project specific, so we couldn't easily provide this.
(Also note that I'm not an experienced maintainer and have no idea how idiomatic this advice is, so take it with a grain of salt).

Besides that, `bevy_cli` exposes shell completions under the `completions` subcommand, which could (and probably should) be idiomatically packaged using something like the following (requires `installShellFiles` in `nativeBuildInputs`:
```nix
postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
  installShellCompletion --cmd bevy \
    --bash <($out/bin/bevy completions bash) \
    --fish <($out/bin/bevy completions fish) \
    --zsh <($out/bin/bevy completions zsh)
  '';
```
[(reference for installShellCompletion)](https://nixos.org/manual/nixpkgs/stable/#installshellfiles-installshellcompletion)
