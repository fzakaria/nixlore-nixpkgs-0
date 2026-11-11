From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: ignore structured attrs for source epoch
Date: Wed, 11 Nov 2026 18:00:37 +0000
Message-ID: <586202.r5863244573@nixpkgs.nixlore.dev>
In-Reply-To: <586202@nixpkgs.nixlore.dev>
References: <586202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586202#pullrequestreview-5863244573
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Yikes, this is a nasty bug. I went digging. I think the root cause fix is in Nix (or Lix) itself.

- https://github.com/NixOS/nix/issues/16799

However, this change isn't done. As Yoda said, "No, there is another..."

- `.attrs.json` and `.attrs.sh` (structured attrs)
- `.attr-<hash>` (`passAsFile`)
- [`exportReferencesGraph`](https://nix.dev/manual/nix/2.35/language/advanced-attributes.html#adv-attr-exportReferencesGraph) outputs

I think the right fix is a little more involved. Instead of listing names, let's record the regular files that are already in `$NIX_BUILD_TOP` when the hook is sourced (that is, during stdenv setup, before anything is unpacked) and exclude them by identity with `-samefile`.

Something like:
```bash
_sourceDateEpochIgnoredFiles=()
if [[ -n ${NIX_BUILD_TOP-} ]]; then
    for _sourceDateEpochFile in "$NIX_BUILD_TOP"/* "$NIX_BUILD_TOP"/.*; do
        if [[ -f $_sourceDateEpochFile && ! -L $_sourceDateEpochFile ]]; then
            _sourceDateEpochIgnoredFiles+=("$_sourceDateEpochFile")
        fi
    done
    unset _sourceDateEpochFile
fi
```
and in `updateSourceDateEpoch`:
```bash
    local -a ignored=()
    local file
    for file in "${_sourceDateEpochIgnoredFiles[@]}"; do
        if [[ -f $file && ! -L $file ]]; then
            ignored+=(-not -samefile "$file")
        fi
    done
```
then pass `"${ignored[@]}"` to `find`.

That covers whatever Nix or Lix write there now or in the future, it works however `sourceRoot` is spelled, and doesn't touch tarballs that unpack loose files into the build directory.

The `-f` check at use time matters because `-samefile` errors on a missing file. Only regular, non-symlink files are recorded because that's all `find -type f` can match: it never follows symlinks, and directories, sockets such as recursive Nix's `.nix-socket`, and FIFOs aren't `-type f`.

----

We should also add a regression test in `pkgs/test/stdenv/hooks.nix`.
```nix
  set-source-date-epoch-to-latest-in-build-top = stdenv.mkDerivation {
    name = "test-set-source-date-epoch-to-latest-in-build-top";
    someText = "hello";
    passAsFile = [ "someText" ];
    buildCommand = ''
      cd "$NIX_BUILD_TOP"
      touch --date=1/1/2015 foo
      sourceRoot=.

      _updateSourceDateEpochFromSourceRoot

      [[ $SOURCE_DATE_EPOCH == "1420070400" ]]
      touch $out
    '';
  };
```
Without getting into the absolute esoteric cases (recursive Nix) I think this test catches all the cases I thought about.
