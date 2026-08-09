From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.{shiboken6{,-generator},pyside6}: enable strictDeps, structuredAttrs, fix cross
Date: Sun, 09 Aug 2026 12:21:54 +0000
Message-ID: <526288.c5231495737@nixpkgs.nixlore.dev>
In-Reply-To: <526288@nixpkgs.nixlore.dev>
References: <526288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526288#issuecomment-5231495737
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The recent push has been correctly tested in cross and it works up to and including `pyside6` (needs https://github.com/NixOS/nixpkgs/pull/550761 and https://github.com/NixOS/nixpkgs/issues/514098#issuecomment-4467573978):

```
for p in shiboken6-generator shiboken6 pyside6; do 
    echo $p
    nix-build -A "pkgsCross.aarch64-multiplatform.python3Packages.${p}" >/dev/null 2>&1
    echo $?
done
```

(and without cross).

I've tried to keep as much as possible in the `nativeBuildInputs` and `buildInputs`, but upstream does explicitly provide things like `QFP_PYTHON_HOST_PATH` and `--qtpaths` to help with the build, so I don't think this implementation is so bad - especially considering that cross was completely broken before.

One exception is the list of `-DQt6...DIR` which looks too much like an implementation detail to me (it is used in at least one other package in nixpkgs though). If these are left out, the build succeeds regardless, but the build process complains about missing tools and it builds less.

As I'm not actually interested in cross myself, just in uplifting the modules to use `strictDeps` / `structuredAttrs` I don't have a problem with removing that if it means the PR can move forward.
