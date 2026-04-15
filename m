From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmstudio: Fix signing on Darwin
Date: Wed, 15 Apr 2026 17:22:35 +0000
Message-ID: <507139.c4254081904@nixpkgs.nixlore.dev>
In-Reply-To: <507139@nixpkgs.nixlore.dev>
References: <507139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507139#issuecomment-4254081904
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested latest commit here are my Macbook M4:
> NIXPKGS_ALLOW_UNFREE=1 nix build "github:nixos/nixpkgs?ref=b0f6f5961419c9337989296b2df8d73577876353#lmstudio" --impure

Fails with this:
>        > libc++abi: terminating due to uncaught exception of type std::runtime_error: opening input file: No such file or directory

It's been suggested that [here](https://github.com/deftdawg/nixpkgs/commit/441b1142405dbcb29b927d344c800ec3b61e1001#commitcomment-179621706) that using the non-nix (`/usr/bin/codesign`), doesn't hit that error.

Full log here:

> NIXPKGS_ALLOW_UNFREE=1 nix build "github:nixos/nixpkgs?ref=b0f6f5961419c9337989296b2df8d73577876353#lmstudio" --impure
error: builder for '/nix/store/j74njk9kkykyjpp5fbmcx1c9mf0di6md-lmstudio-0.4.9-1.drv' failed with exit code 134;
       last 25 log lines:
       >                     (Apple_Free : 5): verified   CRC32 $00000000
       > Checksumming GPT Partition Data (Backup GPT Table : 6)…
       > GPT Partition Data (Backup GPT Table: verified   CRC32 $91175516
       > Checksumming GPT Header (Backup GPT Header : 7)…
       >   GPT Header (Backup GPT Header : 7): verified   CRC32 $B114D63A
       > verified   CRC32 $8533C0FD
       > /dev/disk4             GUID_partition_scheme
       > /dev/disk4s1             Apple_APFS
       > /dev/disk5                  EF57347C-0000-11AA-AA11-0030654
       > /dev/disk5s1           41504653-0000-11AA-AA11-0030654 /private/tmp/nix-OYcZnaNtUR
       > Copying extracted content into "sourceRoot"
       > source root is .
       > setting SOURCE_DATE_EPOCH to timestamp 1776272704 of file "./env-vars"
       > warning: file "./env-vars" may be generated; SOURCE_DATE_EPOCH may be non-deterministic
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > no Makefile or custom buildPhase, doing nothing
       > Running phase: installPhase
       **> libc++abi: terminating due to uncaught exception of type std::runtime_error: opening input file: No such file or directory**
       > /nix/store/4c9ajc7qmxd8kaanj1c9v0fbi60bn805-stdenv-darwin/setup: line 1791: 13707 Abort trap: 6              codesign --force --sign - "$mainExe"
       > Ejecting temp directory
       > "disk4" ejected.
       For full logs, run 'nix log /nix/store/j74njk9kkykyjpp5fbmcx1c9mf0di6md-lmstudio-0.4.9-1.drv'.
