From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgphoto2: fix build on macOS
Date: Sun, 09 Aug 2026 15:40:43 +0000
Message-ID: <548463.c5232335456@nixpkgs.nixlore.dev>
In-Reply-To: <548463@nixpkgs.nixlore.dev>
References: <548463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548463#issuecomment-5232335456
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

The `config-nix-unit` failure seems unrelated and already failing on `master`.

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 548463`
Commit: `d1ca460de801d2003fa836c48cea6debe72ea23e`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- tests.config-nix-unit

  :white_check_mark: 12 packages built:

- darktable
- gnome-online-accounts
- gphoto2
- gvfs
- haskellPackages.bindings-sane
- libgphoto2
- perlPackages.ImageSane (perl5Packages.ImageSane)
- python313Packages.gphoto2
- python313Packages.sane
- python314Packages.gphoto2
- python314Packages.sane
- sane-backends

---

tests.config-nix-unit
<pre>          108|           args&#x27;

       … in the right operand of the update (//) operator
         at /nix/store/mvqav19f6hnsh65lc8rxa0bsx66hcjxk-source/pkgs/stdenv/booter.nix:90:48:
           89|     # for the final stage.
           90|     { allowCustomOverrides = index == 1; } // (stageFun prevStage)
             |                                                ^
           91|   ) (lib.lists.reverseList stageFuns);

       … while evaluating the option `allowUnfree&#x27;:

       … while evaluating definitions from `nixpkgs.config&#x27;:

       (stack trace truncated; use &#x27;--show-trace&#x27; to show the full, detailed trace)

       error: infinite recursion encountered

😢 7/8 successful
error: Tests failed</pre>
