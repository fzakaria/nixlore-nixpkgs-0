From: "StephenWithPH" <StephenWithPH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepassxc: fix withKeePassDocs
Date: Fri, 06 Nov 2026 15:55:38 +0000
Message-ID: <584023.c6689130778@nixpkgs.nixlore.dev>
In-Reply-To: <584023@nixpkgs.nixlore.dev>
References: <584023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584023#issuecomment-6689130778
X-GitHub-Login: StephenWithPH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fix does not cover darwin, and darwin breaks in the **default** configuration as well.

On darwin, cmake installs the docs and the man pages inside the app bundle (`KeePassXC.app/Contents/Resources/{docs,man}`), not under `$out/share`. So `$out/share/keepassxc/docs` never exists there, whatever `withKeePassDocs` is set to. `withKeePassDocs` defaults to `true`, so the move still runs and the build fails:

```
-- Installing: /nix/store/...-keepassxc-2.8.0/Applications/KeePassXC.app/Contents/Resources/docs/KeePassXC_UserGuide.html
-- Installing: /nix/store/...-keepassxc-2.8.0/Applications/KeePassXC.app/Contents/Resources/man/man1/keepassxc.1
-- Installing: /nix/store/...-keepassxc-2.8.0/Applications/KeePassXC.app/Contents/Resources/man/man1/keepassxc-cli.1
mv: cannot stat '/nix/store/...-keepassxc-2.8.0/share/keepassxc/docs/': No such file or directory
```

That is `release-26.05` on aarch64-darwin with default arguments. The docs and the man pages do build and install; they just land in the bundle.

So on stable this breaks every darwin user who has keepassxc in a system or home-manager profile, not only the users who disable the docs. `meta.platforms` includes `lib.platforms.darwin`.

There is a second problem behind the `mv`. `man` is a declared output, and nix fails a build that does not create a declared output. On darwin, `_multioutDocs` finds no `$out/share/man` to move. A fix that only guards the `mv` therefore leaves `man` empty, and the build still fails with `failed to produce output path`. A darwin fix must also populate `doc` and `man`, or not declare them on darwin.

Two options:

1. Do not split the outputs on darwin. Keep `outputs = [ "out" ]` and skip the block. This restores the behaviour before 8be8790, where darwin worked.

2. Read the docs and the man pages from the bundle on darwin:

```nix
postInstall = lib.concatLines [
  (lib.optionalString (withKeePassDocs && !stdenv.hostPlatform.isDarwin) ''
    mkdir -p $doc/share/doc
    mv $out/share/keepassxc/docs/ $doc/share/doc/keepassxc
  '')

  (lib.optionalString (withKeePassDocs && stdenv.hostPlatform.isDarwin) ''
    resources="$out/Applications/KeePassXC.app/Contents/Resources"
    mkdir -p $doc/share/doc $man/share
    cp -R "$resources/docs" "$doc/share/doc/keepassxc"
    cp -R "$resources/man" "$man/share/man"
  '')

  # ... the existing darwin bin symlinks and browser blocks
];
```

Option 2 copies instead of moves, because the app reads its own help from the bundle.

I run option 2 as an overlay on aarch64-darwin now. The `out`, `doc` and `man` outputs all contain the correct files.
