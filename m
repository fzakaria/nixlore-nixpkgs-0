From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] llvmPackages_{12,13,14,15,16,17}: drop
Date: Sun, 07 Sep 2025 20:03:48 +0000
Message-ID: <440273.c3264008798@nixpkgs.nixlore.dev>
In-Reply-To: <440273@nixpkgs.nixlore.dev>
References: <440273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440273#issuecomment-3264008798
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I do not understand the listed rebuilds for `haskellPackages.GlomeVec` and `haskellPackages.spaceprobe`. Any insights?

Both of these use `llvmPackages.llvm` as a dependency. I assume that this `llvmPackages` is kept in-sync with the one that the compiler uses, for `spaceprobe` it seems very explicit:

```nix
spaceprobe = addBuildTool self.buildHaskellPackages.llvmPackages.llvm super.spaceprobe;
```

(configuration-nix.nix)
