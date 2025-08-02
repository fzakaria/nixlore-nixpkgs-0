From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixosOptionsDoc broken documentation example
Date: Sat, 02 Aug 2025 10:29:52 +0000
Message-ID: <430335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430335
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following example from the documentation for `nixosOptionsDoc` won't work. It appears the module system is not lazy enough to just evaluate the `options` with an empty `baseModules`, but will start to fail in `config` due to missing options if any of the modules in `modules` sets any options in `config` that are normally defined in `baseModules` *even if said configuration is gated behind `mkIf`*.

The answer seems to be to just delete this example unless something knows something I don't. I'm partially opening this issue because it's a real shame: It would be great if there was some way to generate documentation for *just* a given list of (downstream) modules without reproducing (most of) the NixOS manual (or [filtering](https://github.com/openlab-aux/vuizvui/blob/b5b82d3d67a5ea2f720a20fdb72e37ce1b41edd3/release.nix#L191-L192)).

https://github.com/NixOS/nixpkgs/blob/bd210dd16af288350175f92bbadc4a29f213ac83/nixos/lib/make-options-doc/default.nix#L56-L73

cc @hsjobeki who appears to have written this

---
GitHub: https://github.com/NixOS/nixpkgs/issues/430335
