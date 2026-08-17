From: "mishushakov" <mishushakov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.e2b: 1.5.1 -> 2.35.0, python3Packages.e2b-code-interpreter: 1.5.1 -> 2.9.0
Date: Mon, 17 Aug 2026 14:10:23 +0000
Message-ID: <546306.rc3796901357@nixpkgs.nixlore.dev>
In-Reply-To: <546306.rc3758150763@nixpkgs.nixlore.dev>
References: <546306@nixpkgs.nixlore.dev> <546306.rc3758150763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546306#discussion_r3796901357
X-GitHub-Login: mishushakov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/e2b-code-interpreter/default.nix b/pkgs/development/python-modules/e2b-code-interpreter/default.nix

Done, and fixed the other occurrence too — it was the identical `preCheck` in `e2b`. Both now read:

```nix
  # Import e2b from $out rather than the source tree.
  preCheck = ''
    rm -r e2b
  '';
```

I grepped the whole PR for comments inside `''…''` blocks and those two were the only ones; the `postPatch` comments in `e2b` and `pyqwest` were already outside the string.
