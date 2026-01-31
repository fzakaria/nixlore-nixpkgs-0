From: "Bad3r" <Bad3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: make-options-doc: builtins.toFile creates options.json without proper store path context
Date: Sat, 31 Jan 2026 18:05:27 +0000
Message-ID: <485682.c3828942298@nixpkgs.nixlore.dev>
In-Reply-To: <485682@nixpkgs.nixlore.dev>
References: <485682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485682#issuecomment-3828942298
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Additional context:**

This warning appears to have been introduced around Nix 2.31.x (late September / early October 2025) based on user reports. The exact commit that added this warning is not documented in the release notes.

Related issues:
- [home-manager #7935](https://github.com/nix-community/home-manager/issues/7935) - Same warning affecting home-manager documentation
- [NixOS/nix #14011](https://github.com/NixOS/nix/issues/14011) - Proposal for `builtin:write-file` which would be a proper solution

The pattern in question:
```nix
options = builtins.toFile "options.json" (
  builtins.unsafeDiscardStringContext (builtins.toJSON optionsNix)
);
```

Uses `unsafeDiscardStringContext` to strip store path context so `builtins.toFile` can accept the content, but this loses dependency tracking - which Nix now warns about.
