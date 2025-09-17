From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `pkgsTargetTarget` is empty
Date: Wed, 17 Sep 2025 15:53:15 +0000
Message-ID: <443784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443784
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When trying to run a cross-compiled test in a separate derivation on the target system (i.e. without virtualization), I would like to use `pkgsTargetTarget`, as this seems to be the intended use case for this cross stage.
However, it's virtually empty:

```nix
nix-repl> legacyPackages.x86_64-linux.pkgsCross.aarch64-darwin.pkgsTargetTarget 
{
  __raw = true;
  recurseForDerivations = false;
  stdenv = { ... };
}
```

I imagine this is not desirable for many users, who may not have a remote builder for the target platform, if that even makes sense at all, so perhaps it should be possible to explicitly disable this stage in such a way that it emits friendly messages about not being able to run `targetTarget` builds, rather than failing hard with a "missing attribute" error or similar.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/443784
