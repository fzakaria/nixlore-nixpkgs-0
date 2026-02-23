From: "Letgamer" <Letgamer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] burpsuite: additional CLI Flags, added license config
Date: Mon, 23 Feb 2026 09:29:12 +0000
Message-ID: <493135.c3943599680@nixpkgs.nixlore.dev>
In-Reply-To: <493135@nixpkgs.nixlore.dev>
References: <493135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493135#issuecomment-3943599680
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added the License Config check and tested it using this:
```nix
nix build --impure --expr '
let
  pkgs = import ./. {};
in
pkgs.burpsuite.override { proEdition = true; }
'
```
and:
```nix
nix build --impure --expr '
let
  pkgs = import ./. {
    config = { burpsuite.accept_license = true; };
  };
in
pkgs.burpsuite.override { proEdition = true; }
'
```
