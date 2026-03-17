From: "Cloudef" <Cloudef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: make the default ld interpreter path work like /usr/bin/env already does
Date: Tue, 17 Mar 2026 01:49:36 +0000
Message-ID: <490000.c4071787952@nixpkgs.nixlore.dev>
In-Reply-To: <490000@nixpkgs.nixlore.dev>
References: <490000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490000#issuecomment-4071787952
X-GitHub-Login: Cloudef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want to do this but don't want nix-ld for some reason, then you can add:
```nix
environment.ldso = pkgs.stdenv.cc.bintools.dynamicLinker;
```
in your configuration.nix / flake. Obviously this will fail for any binary that expects additional libraries in /usr/lib.
