From: "Sirius902" <Sirius902@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: the 64-bit client can't start games
Date: Sun, 19 Apr 2026 23:03:41 +0000
Message-ID: <505824.c4277025012@nixpkgs.nixlore.dev>
In-Reply-To: <505824@nixpkgs.nixlore.dev>
References: <505824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505824#issuecomment-4277025012
X-GitHub-Login: Sirius902
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this NixOS module also fixes the issue for now. I think it's doing effectively the same thing the patch [from here](https://github.com/NixOS/nixpkgs/issues/505824#issuecomment-4276944333) is doing.
```nix
{pkgs}: {
  programs.steam.package = pkgs.steam.override {
    buildFHSEnv = args:
      pkgs.buildFHSEnv (args
        // {
          extraBuildCommands =
            (args.extraBuildCommands or "")
            + ''
               rm -f $out/usr/sbin/ldconfig
               cp ${pkgs.glibc.bin}/bin/ldconfig $out/usr/sbin/ldconfig
            '';
        });
  };
}
```
