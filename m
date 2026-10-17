From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codebase-memory-mcp: 0.11.0 -> 0.12.0
Date: Sat, 17 Oct 2026 12:41:11 +0000
Message-ID: <574836.rc4302687648@nixpkgs.nixlore.dev>
In-Reply-To: <574836.rc4301989125@nixpkgs.nixlore.dev>
References: <574836@nixpkgs.nixlore.dev> <574836.rc4301989125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574836#discussion_r4302687648
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codebase-memory-mcp/package.nix b/pkgs/by-name/co/codebase-memory-mcp/package.nix

OK so I think the correct thing to do here would be to mark it as broken on `musl`. That said, all dependencies seem to build, and it actually doesn't seem to be an impossible feat:

- The web UI mebed script needs patching to use `"${LD:-ld}"` instead of `ld` (should be upstreamed)
- There are some overflow errors caught by the `musl-gcc` that somehow gets past the regular `gcc`, but these may also be genuine errors and could be fixed

For now I'll just mark it as broken on `musl`, but now it got me interested, maybe a full `musl` build is doable.
