From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] cargo-tauri_1: fix eval
Date: Sun, 08 Mar 2026 13:17:35 +0000
Message-ID: <497876.r3911441055@nixpkgs.nixlore.dev>
In-Reply-To: <497876@nixpkgs.nixlore.dev>
References: <497876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497876#pullrequestreview-3911441055
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> **Before merging, ensure that this backport is [acceptable for the release](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases).**

At the moment, [the “Changes acceptable for releases” section of `CONTRIBUTING.md` says:](https://github.com/NixOS/nixpkgs/blob/8344b6715dfd8b2484e35a26f6f2376223d41992/CONTRIBUTING.md#changes-acceptable-for-releases)

> The release branches should generally only receive backwards-compatible changes, both for the Nix expressions and derivations.
> Here are some examples of changes that are okay to backport:
> - ✔️ New packages, modules and functions
> - ✔️ Security fixes
> - ✔️ Package version updates
>   - ✔️ Patch versions with fixes
>   - ✔️ Minor versions with new functionality, but no breaking changes

This pull request appears to be a bug fix so I think that it is acceptable for releases.

According to the title of this pull request, this pull request fixes the eval for `cargo-tauri_1`. However, I am able to successfully eval the version of `cargo-tauri_1` that’s in the `release-25.11` branch by doing the following:

1. Create a file named `cargo-tauri_1.nix` that contains the following Nix expression:

    ```nix
    # This file is dedicated to the public domain using 🅭🄍1.0:
    # <https://creativecommons.org/publicdomain/zero/1.0>.
    let
      # This is the tip of the release-25.11 branch at the moment.
      nixpkgsCommit = "94c0ed064fb06a898e04593cec4d8a1545746454";
      nixpkgsDirectory = builtins.fetchTarball {
        url = "https://github.com/NixOS/nixpkgs/archive/${nixpkgsCommit}.tar.gz";
        sha256 = "1375s63p282vmrihb4rmwl5myg0isc0j498dk667gi81a5hwsq9b";
      };
      pkgs = import nixpkgsDirectory { };
    in
    pkgs.cargo-tauri_1
    ```
1. Build that Nix expression by running this command:

    ```bash
    nix-build <path to cargo-tauri_1.nix>
    ```
That being said, if I change that Nix expression so that it builds `cargo-tauri_1.hook` instead of `cargo-tauri_1`, then I do get an evaluation failure:

<pre><samp>error:
       … while calling the 'derivationStrict' builtin
         at &lt;nix/derivation-internal.nix&gt;:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'tauri-hook'
         whose name attribute is located at /nix/store/10gh184wnqk498d27blghc1452d962yl-source/pkgs/stdenv/generic/make-derivation.nix:541:13

       … while evaluating attribute 'fixupScript' of derivation 'tauri-hook'
         at /nix/store/10gh184wnqk498d27blghc1452d962yl-source/pkgs/by-name/ca/cargo-tauri/hook.nix:39:5:
           38|
           39|     fixupScript = lib.optionalString stdenv.hostPlatform.isLinux ''
             |     ^
           40|       gappsWrapperArgs+=(

       … from call site
         at /nix/store/10gh184wnqk498d27blghc1452d962yl-source/pkgs/by-name/ca/cargo-tauri/hook.nix:39:19:
           38|
           39|     fixupScript = lib.optionalString stdenv.hostPlatform.isLinux ''
             |                   ^
           40|       gappsWrapperArgs+=(

       … while calling 'optionalString'
         at /nix/store/10gh184wnqk498d27blghc1452d962yl-source/lib/strings.nix:766:26:
          765|   */
          766|   optionalString = cond: string: if cond then string else "";
             |                          ^
          767|

       error: attribute 'gst-plugin' missing
       at /nix/store/10gh184wnqk498d27blghc1452d962yl-source/pkgs/by-name/ca/cargo-tauri/hook.nix:43:50:
           42|         # Not picked up automatically by the wrappers from the propagatedBuildInputs.
           43|         --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "${cargo-tauri.gst-plugin}/lib/gstreamer-1.0/"
             |                                                  ^
           44|       )
</samp></pre>

I can confirm that this pull request fixes the evaluation failure for `cargo-tauri_1.hook`.

Reviewed-by: Jayman2000 <Jayman2000@users.noreply.github.com>
