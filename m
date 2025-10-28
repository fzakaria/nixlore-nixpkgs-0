From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Reapply "splice.nix: make pkgs splicedPackages"
Date: Tue, 28 Oct 2025 15:36:31 +0000
Message-ID: <456138.c3457124821@nixpkgs.nixlore.dev>
In-Reply-To: <456138@nixpkgs.nixlore.dev>
References: <456138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456138#issuecomment-3457124821
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The changed packages now are:
- extra-container
- mmseqs2
- nixos-container
- nixos-install-tools
- nixpkgs-manual
- tests.nixos-functions.nixos-test

Everything except `mmseqs2` is uncritical, because they just pull in the whole nixpkgs source or `lib/` or so. But `mmseqs2`... is *cursed*:

```
• The set of input derivation names do not match:
    - zstd-static-x86_64-unknown-linux-musl-1.5.7
    + zstd-1.5.7
```

https://github.com/NixOS/nixpkgs/blob/dd42bb139254a49581a56471fe2dc9cbc27da589/pkgs/by-name/mm/mmseqs2/package.nix#L22-L25

Now, that's worrying in two aspects:
- Why does anyone pull in a single dependency from `pkgsStatic`? How does that even work - mixing glibc and musl in the same build?
- Why does this change with this PR? That's not good, I think.
