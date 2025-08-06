From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnugrep: move to by-name
Date: Wed, 06 Aug 2025 10:48:59 +0000
Message-ID: <431361.c3159519928@nixpkgs.nixlore.dev>
In-Reply-To: <431361@nixpkgs.nixlore.dev>
References: <431361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431361#issuecomment-3159519928
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could the error be related to the fact that `pkgs/stdenv/linux/default.nix` redefines `gnugrep` somehow across its stages?

At least the following indicates that this is related:

```
nix-repl> builtins.unsafeGetAttrPos "gnugrep" pkgs
{
  column = 15;
  file = "[...]/pkgs/stdenv/linux/default.nix";
  line = 879;
}
```
