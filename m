From: "removed-user" <removed-user@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Refractor nix-specific modules into "raw/pure nixpkgs" modules
Date: Sun, 07 Jun 2026 01:55:42 +0000
Message-ID: <528997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528997
X-GitHub-Login: removed-user
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prelude: 
Some modules are used to configure the way that nix and nixpkgs themselves work, by setting configuration for files.

They then create those files, and install them as a package/derivation. 

An example is 
nixpkgs/nixos/modules/config/nix.nix

That doesn't make sense though, because it doesn't cover the use-case for - every nix user that doesn't use nixos.

By that logic it much more sense to move the config file generator logic into it's own module, like:

nixpkgs/modules/generic/nix-config.nix

Which any/all nix and nixpkgs users can use.
While still allowing for NixOS specifics, like setting environment.etc. the result 

`nixpkgs/nixos/modules/config/nix-stub.nix` 

To be a module containing nixos specific features, functions and options, which would merge the file... 
 `nixpkgs/modules/generic/nix-config.nix`
 into itself. Still filling nixos specific needs, and with no apparent change to the end user... 
 
While putting the generator itself under nixpkgs, for everyone to use. 
 
 
That way all nixpkgs users could easily use the nix-config "file generator", options module, and it would run a function to generate an attrset/representation of that file. 

While actually mapping that output to a file, or specifically to `environment.etc` options - could be done in the NixOS modules themselves.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/528997
