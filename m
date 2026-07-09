From: "kylesferrazza" <kylesferrazza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeDarwinBundle: forward the icon name to write-darwin-bundle
Date: Thu, 09 Jul 2026 15:04:07 +0000
Message-ID: <539279.c4926516333@nixpkgs.nixlore.dev>
In-Reply-To: <539279@nixpkgs.nixlore.dev>
References: <539279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539279#issuecomment-4926516333
X-GitHub-Login: kylesferrazza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`poc.nix`:
```nix
let
  pkgsForFlake = flakeRef: (builtins.getFlake flakeRef).legacyPackages.${builtins.currentSystem};
  nixpkgs-unstable = pkgsForFlake "github:nixos/nixpkgs/nixpkgs-unstable";
  my-branch = pkgsForFlake "github:kylesferrazza/nixpkgs/fix-make-darwin-bundle-icon";
  buildTestDrv =
    pkgs:
    pkgs.stdenv.mkDerivation {
      name = "test";
      dontUnpack = true;
      preHook = ''
        source ${
          pkgs.makeDarwinBundle {
            name = "test";
            exec = "test";
            icon = "iconname";
          }
        }
      '';
      meta = {};
    };
    getIcnsInPkg = p: builtins.readFile (nixpkgs-unstable.runCommand "grep-icns" {} ''
      grep icns "${p}/Applications/test.app/Contents/Info.plist" > $out
    '');
in
{
  unstable = getIcnsInPkg (buildTestDrv nixpkgs-unstable);
  branch = getIcnsInPkg (buildTestDrv my-branch);
}
```
Result:
```bash
❯ nix eval --file poc.nix --json
{
  "branch": "\t<string>test.icns</string>\n\t\t<string>test.icns</string>\n",
  "unstable": "\t<string>.icns</string>\n\t\t<string>.icns</string>\n"
}
```
