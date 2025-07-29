From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libsoup_2_4: mark vulnerable
Date: Tue, 29 Jul 2025 06:46:50 +0000
Message-ID: <427813.c3130916918@nixpkgs.nixlore.dev>
In-Reply-To: <427813@nixpkgs.nixlore.dev>
References: <427813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427813#issuecomment-3130916918
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I got unexpectedly hit by this today on nixos unstable on rebuilding the config (no flakes, no home manager): `error: Package ‘libsoup-2.74.3’ in /nix/store/n8dygvqyyysa9ymvz4fc08d0l3ks7nk6-nixos/nixos/pkgs/development/libraries/libsoup/default.nix:134 is marked as insecure, refusing to evaluate.`
> 
> I don't include any of the above mentioned packages directly, so I guess its a dependency of something. Is there an easy way to find out which of my included packages depends on it?

Probably not a discussion to be had in this issue (at least for prolonged amounts of time), but passing `--show-trace` to your build command should give you a chain of "while evaluating derivation". For example, for me it looks like the following:

```
       … while evaluating derivation 'home-manager-path'
         whose name attribute is located at /nix/store/drmc93qxnzzk5cp3b03ppkk95zw0fanb-source/pkgs/stdenv/generic/make-derivation.nix:482:13

        [...]

       … while evaluating derivation 'orca-slicer-v2.3.0'
         whose name attribute is located at /nix/store/drmc93qxnzzk5cp3b03ppkk95zw0fanb-source/pkgs/stdenv/generic/make-derivation.nix:482:13

        [...]

       … while evaluating derivation 'webkitgtk-2.48.3+abi=4.0'
         whose name attribute is located at /nix/store/drmc93qxnzzk5cp3b03ppkk95zw0fanb-source/pkgs/stdenv/generic/make-derivation.nix:482:13

        [...]

       error: Package ‘libsoup-2.74.3’ in /nix/store/drmc93qxnzzk5cp3b03ppkk95zw0fanb-source/pkgs/development/libraries/libsoup/default.nix:134 is marked as insecure, refusing to evaluate.

```
