From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildEnv: use structured attributes and support `<pkg>.overrideAttrs`
Date: Sun, 29 Mar 2026 02:15:55 +0000
Message-ID: <434815.r4026267850@nixpkgs.nixlore.dev>
In-Reply-To: <434815@nixpkgs.nixlore.dev>
References: <434815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434815#pullrequestreview-4026267850
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @ShamrockLee -- I love this and look forward to merging it. I found one real bug and have a few Perl nits.

## Bug: `builder.pl` hardcodes `outputs.out`, breaks multi-output buildEnv

`texliveSmall` fails to build with this PR. The issue is at `builder.pl:30`:
```perl
$out = $attrsFromJSONRef->{"outputs"}->{"out"};
```
texlive's `build-tex-env.nix:278-296` creates separate `buildEnv` derivations for non-standard outputs (`man`, `info`) with `derivationArgs.outputs = [ outName ]`. So the `info` output derivation's JSON looks like:
```json
{ "outputs": { "info": "/nix/store/..." } }
```
…and `outputs.out` is `undef`. The old code used `$ENV{"out"}` which stdenv always set correctly regardless of output name.

The fix probably needs to figure out which output path to use from the JSON rather than hardcoding `"out"`. Maybe take the first key from the `outputs` map, or add a dedicated attribute for it.

Build log:
```
structuredAttrs is enabled
pkgs.buildEnv warning: Use of uninitialized value $out in string at builder.pl line 283.
pkgs.buildEnv error: cannot create directory `/': No such file or directory at builder.pl line 287.
```
Repro: `nix-build -A texliveSmall` (the `info` sub-derivation fails).

## Perl nits

1. **Copy-pasted error message** at line 26:
   ```perl
   open FILE, $ENV{"NIX_ATTRS_JSON_FILE"} or die "cannot open extra paths file ...";
   ```
   Says "extra paths file" — should say something like "structured attrs JSON file".

2. **Single-line JSON assumption** at line 27:
   ```perl
   my $attrsFromJSONRef = decode_json <FILE>;
   ```
   `<FILE>` in this context reads one line. Nix's JSON happens to be single-line today, but it's an implementation detail. Safer to slurp the whole file:
   ```perl
   my $json_text = do { local $/; <FILE> };
   my $attrsFromJSONRef = decode_json $json_text;
   ```
3. **Grammar nit** at line 40: `"expect environment variable"` → `"expected environment variable"` or `"missing required environment variable"`.

4. **Markdown in release note** (`rl-2605.section.md:77`): the closing `)` is outside the link text `]` — compare with the correctly formatted version in `buildenv.section.md:15`.

Everything else looks good to me. The `finalAttrs.chosenOutputs` reference in `extraPathsFrom` is a nice correctness improvement, the `passAsFile` removal is clean, and the test coverage is thorough.
