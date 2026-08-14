From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdbm: enable strictDeps, enable structuredAttrs
Date: Fri, 14 Aug 2026 18:16:59 +0000
Message-ID: <551851.c5296702190@nixpkgs.nixlore.dev>
In-Reply-To: <551851@nixpkgs.nixlore.dev>
References: <551851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551851#issuecomment-5296702190
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You may be interested in the following:

diff.nix:
```nix
{
    nixpkgs1,
    nixpkgs2,
    attr,
    platform ? builtins.currentSystem,
    nixpkgsChk ? <nixpkgs>,
    nixpkgsChkArgs ? {},
}:
let
  pkgsChk = import nixpkgsChk nixpkgsChkArgs;
  inherit (pkgsChk) lib runCommand;
  pkgs1 = (builtins.getFlake nixpkgs1).outputs.legacyPackages.${platform};
  pkgs2 = (builtins.getFlake nixpkgs2).outputs.legacyPackages.${platform};
  pkg1 = pkgs1.${attr};
  pkg2 = pkgs2.${attr};
  outputs = if pkg1.outputs == pkg2.outputs then pkg1.outputs else throw "Packages have mismatched outputs";
  cmpPaths = a: b: ''
      diff <(nix-store --dump ${a} | sed -E -e 's_/nix/store/[^-]*__g') <(nix-store --dump ${b} | sed -E -e 's_/nix/store/[^-]*__g')
  '';
  text = lib.strings.concatMapStringsSep "\n" (out: cmpPaths pkg1.${out} pkg2.${out}) outputs;
  checker = runCommand "check" {
    nativeBuildInputs = [
      pkgsChk.nix
      pkgsChk.diffutils
      pkgsChk.gnused
      pkgsChk.coreutils
    ];
  } ''
    ${text}
    touch $out
  '';
in checker
```
`nix-build ./diff.nix --argstr attr gdbm --argstr nixpkgs1 'github:SFrijters/nixpkgs/b79b63239a611d9fcd98683e4a7cd1691d7c69c0' --argstr nixpkgs2 'github:SFrijters/nixpkgs/ab08da28a1632c736477a914a6fa40fe12af73ee'`
