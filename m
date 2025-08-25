From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Deprecate lib.inNixShell
Date: Mon, 25 Aug 2025 16:26:48 +0000
Message-ID: <436814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436814
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd propose to deprecate the `lib.inNixShell` function. The problems related to it are well known by now. Basically, the `IN_NIX_SHELL` variable leaks like hell and is easy to set unintentionally, e.g. via `nix-direnv` which makes for confusing behavior of Nix expressions for users.


- https://github.com/NixOS/nixpkgs/issues/9438


…and there is even an alternative: https://github.com/NixOS/nix/pull/3168.

I think this issue is even more insidious today since the feature isn't particularly well known. Also many people today interact with Nix via experimental interfaces that no longer share this mechanism (?).

Can we add a warning in `lib` for `inNixShell`? Would this violate the eval cleanliness check? This would discourage its use and also use of tools like `developPackage` without the need for us to remove them (and breaking downstream expressions) and would also make it clearer to users how their expressions may behave under certain circumstances.

cc @infinisil @roberth @NixOS/haskell @hsjobeki

---
GitHub: https://github.com/NixOS/nixpkgs/issues/436814
