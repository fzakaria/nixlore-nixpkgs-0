From: "rekyuu" <rekyuu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: blender 5.1.0: segfault on startup due to LLVM version mismatch (LLVM 19 via OSL + LLVM 21)
Date: Tue, 28 Apr 2026 21:30:19 +0000
Message-ID: <508671.c4339216152@nixpkgs.nixlore.dev>
In-Reply-To: <508671@nixpkgs.nixlore.dev>
References: <508671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508671#issuecomment-4339216152
X-GitHub-Login: rekyuu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2f1ec9fe15f3e5ae4adf631d685c6261ba001eac worked for me. Was able to open a project and perform a render.

Tested using

```sh
$ nix run --impure --expr '(builtins.getFlake "github:nixos/nixpkgs/2f1ec9fe15f3e5ae4adf631d685c6261ba001eac").legacyPackages.${builtins.currentSystem}.blender' .
```

I'll also compile with `rocmSupport` and see if I get a similar issue.
