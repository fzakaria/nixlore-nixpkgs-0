From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: cleanup common-config after 5.4 drop
Date: Thu, 30 Oct 2025 22:49:01 +0000
Message-ID: <456924.c3470554938@nixpkgs.nixlore.dev>
In-Reply-To: <456924@nixpkgs.nixlore.dev>
References: <456924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456924#issuecomment-3470554938
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unsure about how to generate + diff easily; the configure step seems to be inside the whole kernel derivation and there is no externally available expression to get it.

Eg, `nix eval .#linuxPackages_5_10.kernel.commonStructuredConfig` does get the config and is an input for generic.nix but it includes everything (even things that would not match)

I think I feel ok with no-rebuild of a kernel + 0 rebuild count

Tested the following not resulting in a rebuild:

```
nix build .#linuxPackages_5_10.kernel
nix build .#linuxPackages_5_14.kernel
```
