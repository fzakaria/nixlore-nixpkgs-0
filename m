From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kiro: init at 0.2.13
Date: Thu, 07 Aug 2025 16:03:39 +0000
Message-ID: <425607.c3164840968@nixpkgs.nixlore.dev>
In-Reply-To: <425607@nixpkgs.nixlore.dev>
References: <425607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425607#issuecomment-3164840968
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**issue**: trivial use of `inherit` (line 12)

Remove `inherit` usage here since we should avoid refactoring derivation code for consistency.

``` nix
    inherit (stdenv) hostPlatform;
```


**issue**: Unneeded logic in `sources` attrset

``` nix
  src = sources.${hostPlatform.system} or (throw "Unsupported platform for Kiro");
```

This throw is not needed as Nix will error out automatically and this is already guarded by `meta.platforms` I see this is used in `pkgs/applications/editors/vscode/vscode.nix` but I argue it's not really needed.

Reference error:
``` shell
     error: attribute 'aarch64-linux' missing
       at /home/user/Projects/Forge/nixpkgs/pkgs/by-name/ki/kiro/package.nix:28:9:
           27|   };
           28|   src = sources.${hostPlatform.system};
             |         ^
           29| in
```

**suggestion**: updateScript and sources

One strategy I would suggest is to separate out the sources from the derivation `package.nix` and use a `sources.json` instead, and use the `lib.importJSON` to import it within the derivation.
