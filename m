From: "CathalMullan" <CathalMullan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-lc: generate Rust bindings
Date: Mon, 15 Jun 2026 02:04:42 +0000
Message-ID: <531534.c4703910293@nixpkgs.nixlore.dev>
In-Reply-To: <531534@nixpkgs.nixlore.dev>
References: <531534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531534#issuecomment-4703910293
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> were you able to get such a use case to work as-is? if not, we might have to restructure how the outputs are used (maybe `share/rust` needs to be in `$lib` instead of `$dev`?).

Sorry, I should have mentioned in this PR like I did in #528433, but this won't work as is with aws-lc-rs. We'll need a separate package which symlinks the outputs to be compatible.

Something like:

```nix
{
  lib,
  stdenvNoCC,
  writeText,
  aws-lc,
}:

stdenvNoCC.mkDerivation {
  inherit (aws-lc) version;
  pname = "rust-aws-lc-sys";

  dontUnpack = true;

  installPhase = ''
    runHook preInstall

    mkdir -p $out
    ln -s ${lib.getLib aws-lc}/lib $out/lib
    ln -s ${lib.getDev aws-lc}/include $out/include
    ln -s ${lib.getDev aws-lc}/share $out/share

    runHook postInstall
  '';

  setupHook = writeText "setup-hook.sh" ''
    export AWS_LC_SYS_SYSTEM_DIR="@out@"
  '';
}
```
