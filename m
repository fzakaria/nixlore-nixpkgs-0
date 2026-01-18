From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_wrapPython_in_nativeBuildInputs_breaks_cross-compilation_(?= =?utf-8?q?=E2=89=8851_affected_packages)?=
Date: Sun, 18 Jan 2026 12:15:26 +0000
Message-ID: <480392.c3765229528@nixpkgs.nixlore.dev>
In-Reply-To: <480392@nixpkgs.nixlore.dev>
References: <480392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480392#issuecomment-3765229528
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I decided to minimize the changes in the Samba PR due to the lack of consensus here, and I edited the issue's top text accordingly. I also found 1 package that isn't affected by this issue, for no clear reason:
> 
> ```
> $ nix why-depends --precise -f. pkgsCross.armv7l-hf-multiplatform.{fio,buildPackages.runtimeShellPackage.out}
> 'pkgsCross.armv7l-hf-multiplatform.fio' does not depend on 'pkgsCross.armv7l-hf-multiplatform.buildPackages.runtimeShellPackage.out'
> ```
> 
> And all shebangs there are indeed correct. This example, and a counter example are written there.

`python3.pkgs.wrapPython` isn't spliced because only top-level sets are spliced and that causes it to have the correct pythonHost

https://github.com/NixOS/nixpkgs/issues/211340

```nix
nix-repl> pkgsCross.aarch64-multiplatform.fio.passthru.python3Packages.wrapPython.__spliced
{
  buildBuild = «derivation /nix/store/rp2a9qbs0d1i8aadrgyvf90bj1mif6zd-wrap-python-hook.drv»;
  buildHost = «derivation /nix/store/rp2a9qbs0d1i8aadrgyvf90bj1mif6zd-wrap-python-hook.drv»;
  buildTarget = «repeated»;
  hostHost = «derivation /nix/store/b1dm9v9m1xwhpki93nwy7ivdb4w58jhp-wrap-python-hook.drv»;
  hostTarget = «repeated»;
}

nix-repl> pkgsCross.aarch64-multiplatform.fio.passthru.python3Packages.wrapPython
«derivation /nix/store/b1dm9v9m1xwhpki93nwy7ivdb4w58jhp-wrap-python-hook.drv»

nix-repl> pkgsCross.aarch64-multiplatform.fio.passthru.python3Packages.wrapPython.pythonHost
«derivation /nix/store/7a8v3c2rwa5k503d71yl8xpnal0b9wam-python3-aarch64-unknown-linux-gnu-3.13.11.drv»

nix-repl> pkgsCross.aarch64-multiplatform.fio.passthru.python3.pkgs.wrapPython
«derivation /nix/store/b1dm9v9m1xwhpki93nwy7ivdb4w58jhp-wrap-python-hook.drv»

nix-repl> pkgsCross.aarch64-multiplatform.fio.passthru.python3.pkgs.wrapPython.pythonHost
«derivation /nix/store/7a8v3c2rwa5k503d71yl8xpnal0b9wam-python3-aarch64-unknown-linux-gnu-3.13.11.drv»

nix-repl> pkgsCross.aarch64-multiplatform.fio.passthru.python3Packages.wrapPython.__spliced.buildHost.pythonHost
«derivation /nix/store/2s2zik6gyc4s3pf1nm7lbfii8699dsab-python3-3.13.11.drv»
```
