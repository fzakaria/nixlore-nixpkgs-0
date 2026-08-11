From: "jbgi" <jbgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] top-level: fix package set variants inside NixOS configurations
Date: Tue, 11 Aug 2026 09:48:10 +0000
Message-ID: <550890.c5251563736@nixpkgs.nixlore.dev>
In-Reply-To: <550890@nixpkgs.nixlore.dev>
References: <550890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550890#issuecomment-5251563736
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What will be the alternative for this kind of pattern (sharing a `pkgs` among multiple evaluations if possible):
```nix
nix-instantiate --eval --strict -E 'let pkgs = import ./. {}; in (import ./nixos/lib/eval-config.nix {
  modules = [({lib, config, ...}: {nixpkgs.pkgs = lib.mkIf (config.nixpkgs.config == {}) pkgs;})];
}).config.system.build.toplevel'
```
?
(with this PR and previous, it fails with 
```nix
       error: infinite recursion encountered
       at ./nixos/modules/misc/nixpkgs.nix:146:18:
          145|       # This shadows the deferredModule to make it look like a submodule
          146|       apply = _: finalPkgs.config;
             |                  ^
          147|       description = ''
```
)
