From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.raylib-python-cffi.tests: fix the eval
Date: Sat, 17 Jan 2026 11:58:01 +0000
Message-ID: <480960.c3763286932@nixpkgs.nixlore.dev>
In-Reply-To: <480960@nixpkgs.nixlore.dev>
References: <480960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480960#issuecomment-3763286932
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As an FYI, this test could use some cleanup.

For example, this is [IFD](https://nix.dev/manual/nix/2.32/language/import-from-derivation):

```nix
    } (builtins.readFile (src + path));
```

importing a file from inside the `src` derivation.

In this case, we don't need to read that file at eval time only to use it to create another derivation. Instead we can write a derivation that copies, symlinks, or directly references the relevant file _at build time_.
