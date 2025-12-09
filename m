From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tests.pkgs-lib: expose the tests included in it
Date: Tue, 09 Dec 2025 08:06:26 +0000
Message-ID: <468941.c3630900399@nixpkgs.nixlore.dev>
In-Reply-To: <468941@nixpkgs.nixlore.dev>
References: <468941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468941#issuecomment-3630900399
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke evaluation and is blocking the `nixpkgs-unstable` channel.
```
$ nix eval -f pkgs/top-level/release.nix unstable.drvPath --show-trace
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'nixpkgs-26.05pre1234.abcdef'
         whose name attribute is located at /path/to/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:541:13

       … while evaluating attribute 'constituents' of derivation 'nixpkgs-26.05pre1234.abcdef'
         at /path/to/nixpkgs/pkgs/build-support/release/default.nix:130:17:
          129|       {
          130|         inherit constituents meta;
             |                 ^
          131|         preferLocalBuild = true;

       error: attribute 'pkgs-lib-tests' missing
       at /path/to/nixpkgs/pkgs/top-level/release.nix:224:9:
          223|         jobs.lib-tests
          224|         jobs.pkgs-lib-tests
             |         ^
          225|         jobs.stdenv.x86_64-linux
```
