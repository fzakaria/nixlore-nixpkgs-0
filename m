From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_wrapPython_in_nativeBuildInputs_breaks_cross-compilation_(?= =?utf-8?q?=E2=89=8851_affected_packages)?=
Date: Fri, 16 Jan 2026 03:10:58 +0000
Message-ID: <480392.c3757907430@nixpkgs.nixlore.dev>
In-Reply-To: <480392@nixpkgs.nixlore.dev>
References: <480392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480392#issuecomment-3757907430
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar Using the follow nix script, I matched ~13665 packages having `wrapPython` in `nativeBuildInputs`.
```nix
{ pkgs }:

let
  inherit (pkgs) lib;

  getPackageMaintainers = pkg:
    if (
      builtins.hasAttr "meta" pkg
      && builtins.hasAttr "maintainers" pkg.meta
    ) then
      builtins.map
      (m: m.github)
      (builtins.filter (builtins.hasAttr "github") pkg.meta.maintainers)
    else [];

  packagesWith =
    cond: prefix: set:
    (lib.flatten (
      lib.mapAttrsToList (
        name: pkg:
        let
          result = builtins.tryEval (
            if lib.isDerivation pkg && cond name pkg then
              [ { path = "${prefix}${name}"; maintainers = getPackageMaintainers pkg; } ]
            else if
              pkg.recurseForDerivations or false || pkg.recurseForRelease or false
            then
              packagesWith cond "${name}." pkg
            else
              [ ]
          );
        in
        if result.success then result.value else [ ]
      ) set
    ));

in packagesWith (
  name: pkg:
    (builtins.hasAttr "nativeBuildInputs" pkg)
    && (builtins.elem pkgs.python3Packages.wrapPython pkg.nativeBuildInputs)
) "" pkgs
```
You can run it using:
```bash
nix eval --impure  --json --expr '(import ./collect.nix) { pkgs = import ./. {}; }'
```
#

I was curious and looked up `zxpy`, which does not have `wrapPython` directly referenced in `nativeBuildInputs`. It seems to be indeed present at evaluation:
```console
nix-repl> :l <nixpkgs>
nix-repl> builtins.elem python3Packages.wrapPython zxpy.nativeBuildInputs 
true
nix-repl> zxpy.nativeBuildInputs
[
  «derivation /nix/store/81f6r9031fpmpv61kf8cq4p8b11xj2ks-python3-3.13.9.drv»
  «derivation /nix/store/7az260pwqr5irv2k90c51g9np020szp3-wrap-python-hook.drv»
  «derivation /nix/store/618yv268y79hshb3pgn13k83pzwypqhw-ensure-newer-sources-hook.drv»
  «derivation /nix/store/94fmzc59g4wm3kp54f76mybilpbnz1ny-python-remove-tests-dir-hook.drv»
  «derivation /nix/store/3622crilmld46qh7jwq9aj1qs5rlr5in-python-catch-conflicts-hook.drv»
  «derivation /nix/store/jw77z7kyg22b89kl97337jcmwyhk38ak-python-remove-bin-bytecode-hook.drv»
  «derivation /nix/store/nwl8qr33s38mqpgl7n2bp0hc2aywq2qm-pypa-build-hook.sh.drv»
  «derivation /nix/store/rwlwdca15axwnlqyg6dcrsd434l2lfyd-python-runtime-deps-check-hook.sh.drv»
  «derivation /nix/store/0ks8xcvrkw3msd8g207izsxfir2l631x-pypa-install-hook.drv»
  «derivation /nix/store/mi50cxwarvr21kgihqcgr8q7pbwqabfv-python-imports-check-hook.sh.drv»
  «derivation /nix/store/75yqq0myfyncp2sslsm5ny2v9qninpwb-python-namespaces-hook.sh.drv»
  «derivation /nix/store/r5whbwhj5vwz69hzh6fk9vmb0gayzw5y-python-output-dist-hook.drv»
  «derivation /nix/store/av0rzz8w3j4i9xa463pl30jl3jg7cppm-python3.13-setuptools-80.9.0.drv»
  «derivation /nix/store/p5fi6jc1ya2kxb4w40zr4q5iqpbf4bsr-uname.drv»
  «derivation /nix/store/pgh9yw7qc5cf9iq89rf8a3advkw6mxkx-pytest-check-hook.drv»
  «derivation /nix/store/4kg27wzggzy0gmwp888zs96gjh5vnphk-add-bin-to-path-hook.drv»
]
```
