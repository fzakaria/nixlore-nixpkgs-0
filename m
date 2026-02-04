From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/meta-maintainers: set option as internal
Date: Wed, 04 Feb 2026 14:47:11 +0000
Message-ID: <482766.c3847896650@nixpkgs.nixlore.dev>
In-Reply-To: <482766@nixpkgs.nixlore.dev>
References: <482766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482766#issuecomment-3847896650
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Home Manager could use option merging to make it internal, but I wouldn't recommend it, because this is a Determinate Nix bug. They simply shouldn't warn about this.

```nix
nix-repl> (lib.evalModules { modules = [ ./modules/generic/meta-maintainers.nix
  { options.meta.maintainers = lib.mkOption { internal = true; }; } ]; }).
  options.meta.maintainers.internal
true
```
