From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mycustomapplication
Date: Sat, 18 Jul 2026 13:51:27 +0000
Message-ID: <542550.c5011503822@nixpkgs.nixlore.dev>
In-Reply-To: <542550@nixpkgs.nixlore.dev>
References: <542550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542550#issuecomment-5011503822
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The affected versions are not used by an in-tree nixpkgs package yet, so #542585 is being deferred until a package update needs the shared builder change.

For an external `buildFlutterApplication`, the documented `customSourceBuilders` argument provides a local workaround without patching nixpkgs. Save the following as `custom-source-builders.nix` next to your application derivation:

```nix
{ pkgs }:

let
  inherit (pkgs) lib;

  nixpkgsBuilder =
    name:
    pkgs.callPackage (
      pkgs.path + "/pkgs/development/compilers/dart/package-source-builders/${name}"
    ) { };
in
{
  sqlite3 =
    args@{ version, ... }:
    let
      original = (nixpkgsBuilder "sqlite3") args;
    in
    if version == "3.4.0" then
      original.overrideAttrs {
        postPatch = ''
          substituteInPlace lib/src/hook/compile/description.dart \
            --replace-fail "return fromGitHub(LibraryType.sqlite3);" "return LookupSystem('sqlite3');"
        '';
      }
    else
      original;

  sqlite3_flutter_libs =
    args@{ version, ... }:
    let
      original = (nixpkgsBuilder "sqlite3_flutter_libs") args;
    in
    if version == "0.6.0+eol" then
      original.overrideAttrs {
        postPatch = "";
      }
    else
      original;

  sqlcipher_flutter_libs =
    args@{ version, ... }:
    let
      original = (nixpkgsBuilder "sqlcipher_flutter_libs") args;
    in
    if version == "0.7.0+eol" then
      original.overrideAttrs {
        installPhase = ''
          runHook preInstall

          cp -r "$src" "$out"

          runHook postInstall
        '';
      }
    else
      original;
}
```

Then add this argument to your `buildFlutterApplication` call, using the same `pkgs` instance as the Flutter builder:

```nix
customSourceBuilders = import ./custom-source-builders.nix { inherit pkgs; };
```

This override is intentionally limited to the three exact versions from the issue and delegates every other version unchanged to the corresponding nixpkgs builder.

I verified it against unmodified nixpkgs master `55101f259aaebc916e8da16184829b00861a6c55`: all three previously failing source derivations build, older source-builder derivations remain identical, a native-assets Dart bundle returns `42` from SQLite, and a real Flutter 3.41.9 Linux application builds and returns `SQLITE_RESULT=42` in a bounded GUI smoke test.

Assisted-by: pi coding agent / Mika (OpenAI gpt-5.6-sol)
