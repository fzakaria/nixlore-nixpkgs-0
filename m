From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_wrapPython_in_nativeBuildInputs_breaks_cross-compilation_(?= =?utf-8?q?=E2=89=8851_affected_packages)?=
Date: Sun, 18 Jan 2026 01:31:36 +0000
Message-ID: <480392.c3764575037@nixpkgs.nixlore.dev>
In-Reply-To: <480392@nixpkgs.nixlore.dev>
References: <480392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480392#issuecomment-3764575037
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I decided to minimize the changes in the Samba PR due to the lack of consensus here, and I edited the issue's top text accordingly. I also found 1 package that isn't affected by this issue, for no clear reason:

```
$ nix why-depends --precise -f. pkgsCross.armv7l-hf-multiplatform.{fio,buildPackages.runtimeShellPackage.out}
'pkgsCross.armv7l-hf-multiplatform.fio' does not depend on 'pkgsCross.armv7l-hf-multiplatform.buildPackages.runtimeShellPackage.out'
```

And all shebangs there are indeed correct. This example, and a counter example are written there.
