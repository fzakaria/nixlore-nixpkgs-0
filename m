From: "ManUtopiK" <ManUtopiK@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bulwark: ships 18 MB of unusable musl sharp binaries
Date: Thu, 03 Sep 2026 16:01:18 +0000
Message-ID: <559565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/559565
X-GitHub-Login: ManUtopiK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`bulwark` installs sharp's prebuilt binaries for **both** libc flavours, but only one can ever be loaded. sharp resolves its native binary at runtime through `detect-libc` (`familySync()` in `node_modules/sharp/dist/sharp.cjs`), so on a glibc stdenv the `linuxmusl` copies are dead weight in every closure:

    $ nix path-info -Sh nixpkgs#bulwark
    /nix/store/19bxph3pp0cvmk4mfv3aq5qna873sgl6-bulwark-1.9.2   110 MB

    $ du -sh /nix/store/19bxph3...-bulwark-1.9.2/node_modules/@img/*musl*
    18M     .../@img/sharp-libvips-linuxmusl-x64
    308K    .../@img/sharp-linuxmusl-x64

That is ~18 MB, about 16% of the package, that no glibc system can load.
(sharp 0.35.3, `@img/sharp-libvips-*` 1.3.2, x86_64-linux, nixpkgs 34ab99075ac4f7e40cf037eef32cb1c360bb85e9.)

### Steps to reproduce

    nix build nixpkgs#bulwark
    ls result/node_modules/@img/
    # sharp-libvips-linux-x64  sharp-libvips-linuxmusl-x64
    # sharp-linux-x64          sharp-linuxmusl-x64  colour

### Expected behaviour

Only the binaries matching the host libc are installed.

### Suggested fix

`fastmail-desktop` already does this, for the same two packages (`pkgs/by-name/fa/fastmail-desktop/linux.nix`, `preFixup`). The same idea
here, keyed on the platform rather than hardcoded, so it stays correct on a musl stdenv and on aarch64:

```nix
  postInstall = ''
    # sharp picks its native binary by libc (detect-libc), so the copies built
    # for the other libc can never be loaded.
    rm -rf $out/node_modules/@img/*-${
      if stdenv.hostPlatform.isMusl then "linux" else "linuxmusl"
    }-*
  '';
```

(needs stdenv in the argument set). Happy to open a PR if you would rather have one than an issue.

cc @Cameo007

---
GitHub: https://github.com/NixOS/nixpkgs/issues/559565
