From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iso-image: ensure `boot.loader.grub.enable` is disabled by default
Date: Sat, 02 Aug 2025 02:31:25 +0000
Message-ID: <430027.c3146141709@nixpkgs.nixlore.dev>
In-Reply-To: <430027@nixpkgs.nixlore.dev>
References: <430027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430027#issuecomment-3146141709
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@acid-bong `mkForce` will override `mkImageMediaOverride`

```
nix-repl> x = lib.evalModules { modules = [ { options.x = lib.mkOption { type = lib.types.int; }; } { x = lib.mkImageMediaOverride 1; } { x = lib.mkForce 2; } ]; }

nix-repl> x.config.x
2
```
