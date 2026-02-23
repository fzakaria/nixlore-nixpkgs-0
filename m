From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] hyperspeedcube: update license (#469280)
Date: Mon, 23 Feb 2026 20:58:28 +0000
Message-ID: <469658.r3843509466@nixpkgs.nixlore.dev>
In-Reply-To: <469658@nixpkgs.nixlore.dev>
References: <469658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469658#pullrequestreview-3843509466
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

At the moment, [the “Changes acceptable for releases” section of `CONTRIBUTING.md` says:](https://github.com/NixOS/nixpkgs/blob/729483b092cb545579e86d900e7b204ac641b5e9/CONTRIBUTING.md#changes-acceptable-for-releases)

> The release branches should generally only receive backwards-compatible changes, both for the Nix expressions and derivations.
> Here are some examples of changes that are okay to backport:
> - ✔️ New packages, modules and functions
> - ✔️ Security fixes
> - ✔️ Package version updates
>   - ✔️ Patch versions with fixes
>   - ✔️ Minor versions with new functionality, but no breaking changes

This change is acceptable for releases because it is a bug fix.

I was able to test out this pull request by doing the following:

1. Create a file named `hyperspeedcube-license-comparison.nix` that contains the following Nix expression:

    ```nix
    # This file is dedicated to the public domain using 🅭🄍1.0:
    # <https://creativecommons.org/publicdomain/zero/1.0>.
    let
      release-25_11Commit = "e80f56afd41881b9032301905f23808da359c1c9";
      release-25_11Directory = builtins.fetchTarball {
        url = "https://github.com/NixOS/nixpkgs/archive/${release-25_11Commit}.tar.gz";
        sha256 = "1jjb8y8rnzpxzdbxzq8jllq5rsh5f45z261khn4k54k0c5hsv7w3";
      };
      release-25_11Pkgs = import release-25_11Directory { };
      pr469658Directory = release-25_11Pkgs.fetchFromGitHub {
        owner = "noiioiu";
        repo = "nixpkgs";
        rev = "35c3ad6e4f156ef86f89b5dbce767bc2d253db23";
        hash = "sha256-kU24i/WPtquX9JyTBxw4jBMWijfXJJO0M9oG2B+XJ6s=";
      };
      pr469658Pkgs = import pr469658Directory { };
      inherit (release-25_11Pkgs) lib;
    in
    release-25_11Pkgs.runCommand "hyperspeedcube-license-comparison" { } ''
      mkdir -- "$out"
      cd "$out"

      mkdir Current
      cd Current
      printf \
        '%s\n' \
        ${lib.strings.escapeShellArg (lib.strings.toJSON release-25_11Pkgs.hyperspeedcube.meta.license)} \
          > meta.license.json
      ln --symbolic -- ${lib.strings.escapeShellArg release-25_11Pkgs.hyperspeedcube.src} src
      cd ..

      mkdir New
      cd New
      printf \
        '%s\n' \
        ${lib.strings.escapeShellArg (lib.strings.toJSON pr469658Pkgs.hyperspeedcube.meta.license)} \
          > meta.license.json
      ln --symbolic -- ${lib.strings.escapeShellArg pr469658Pkgs.hyperspeedcube.src} src
    ''
    ```
1. Build that Nix expression by running this command:

    ```bash
    nix-build <path to hyperspeedcube-license-comparison.nix>
    ```
1. Inspect the contents of `result`.

By following that procedure, I was able to confirm that the version of the `hyperspeedcube` package in the `release-25.11` branch has an incorrect `meta.license` value (it doesn’t match the licenses declared by Hyperspeedcube’s source code). I was also able to confirm that the version of the `hyperspeedcube` package in this pull request’s branch has a correct `meta.license` value (it does match the license declared by Hyperspeedcube’s source code).

Reviewed-by: Jayman2000 <Jayman2000@users.noreply.github.com>
