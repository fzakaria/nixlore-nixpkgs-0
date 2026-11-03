From: "DmitrySkibitsky" <DmitrySkibitsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotifast: 0.14.2 -> 0.17.1
Date: Tue, 03 Nov 2026 09:24:23 +0000
Message-ID: <581691.rc4452842789@nixpkgs.nixlore.dev>
In-Reply-To: <581691.patch.52dd04313827@nixpkgs.nixlore.dev>
References: <581691@nixpkgs.nixlore.dev> <581691.patch.52dd04313827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581691#discussion_r4452842789
X-GitHub-Login: DmitrySkibitsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spotifast/package.nix b/pkgs/by-name/sp/spotifast/package.nix
> @@ -77,6 +77,11 @@ rustPlatform.buildRustPackage rec {
>  
>    nativeCheckInputs = lib.optionals stdenv.hostPlatform.isLinux [ dbus ];
>  
> +  # Orphan soloist process never appears in the Nix sandbox; upstream CI runs it outside Nix. (https://github.com/crmne/spotifast/commit/fdbb61230b78648b76ff53611b80d882caea8d73)
> +  cargoTestFlags = [
> +    "--skip=soloist::tests::reclaims_a_leftover_soloist_from_this_installation"

@Cleboost
`--skip` is a libtest argument, so it has to come after `--`. `cargoCheckHook` builds the command as `cargo test <cargoTestFlags> -- <checkFlags>` (see `pkgs/build-support/rust/hooks/cargo-check-hook.sh`), so with `cargoTestFlags` cargo gets the flag itself and rejects it:
```
error: unexpected argument '--skip' found

  tip: to pass '--skip' as a value, use '-- --skip'
```
This means `checkPhase` fails. Upstream uses `checkFlags` in fdbb61230b78648b76ff53611b80d882caea8d73 for this reason.
```suggestion
  checkFlags = [
    "--skip=soloist::tests::reclaims_a_leftover_soloist_from_this_installation"
  ];
```
Demo:
```bash
d=$(mktemp -d) && cd "$d" && nix shell nixpkgs#cargo nixpkgs#rustc nixpkgs#gcc -c sh -c '                
cargo init --lib --name t -q
echo "#[cfg(test)] mod tests { #[test] fn a(){} #[test] fn b(){ panic!() } }" > src/lib.rs
echo "== as in PR (cargoTestFlags):"; cargo test -q --skip=tests::b
echo "== as checkFlags:";             cargo test -q -- --skip=tests::b'
== as in PR (cargoTestFlags):
error: unexpected argument '--skip' found

  tip: to pass '--skip' as a value, use '-- --skip'

Usage: cargo test --quiet [TESTNAME] [-- [ARGS]...]

For more information, try '--help'.
== as checkFlags:

running 1 test
.
test result: ok. 1 passed; 0 failed; 0 ignored; 0 measured; 1 filtered out; finished in 0.00s


running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s
```
