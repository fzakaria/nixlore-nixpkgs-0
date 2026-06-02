From: "lesliek-dev" <lesliek-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: setuid use of bubblewrap is not supported in this build
Date: Tue, 02 Jun 2026 02:55:20 +0000
Message-ID: <523200.c4598307657@nixpkgs.nixlore.dev>
In-Reply-To: <523200@nixpkgs.nixlore.dev>
References: <523200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523200#issuecomment-4598307657
X-GitHub-Login: lesliek-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also had this same issue today when I moved to 26.05 and I was able to reproduce the exact same issue and temporary fix as @aron-w.

I originally did the following fast and dirty override before seeing this so was able to confirm it is the setuid field:
```nix
security.wrappers.bwrap = lib.mkForce {
  source = "${pkgs.bubblewrap}/bin/bwrap";
  owner = "root";
  group = "root";
  setuid = false;
  setgid = false;
};
```
removing the overide and simply changing the config to the following yielded the same outcome of steam now being able to run:
```nix
programs = {
    steam = {
      enable = true;
      gamescopeSession.enable = true;
    };
    gamescope = {
      enable = true;
      capSysNice = false;
    };
};
```

After doing a deep dive I think I found the root of the problem; in [`nixos/modules/programs/steam.nix`](https://github.com/NixOS/nixpkgs/blob/release-26.05/nixos/modules/programs/steam.nix), when both `cfg.gamescopeSession.enable` and `gamescopeCfg.capSysNice` are `true`, the following is set (confirmed at lines 221–227 of the 26.05 source):

```nix
    security.wrappers = lib.mkIf (cfg.gamescopeSession.enable && gamescopeCfg.capSysNice) {
      # needed or steam fails
      bwrap = {
        owner = "root";
        group = "root";
        source = "${pkgs.bubblewrap}/bin/bwrap";
        setuid = true;
      };
    };
```
The nixpkgs 26.05 bubblewrap [`package.nix`](https://github.com/NixOS/nixpkgs/blob/release-26.05/pkgs/by-name/bu/bubblewrap/package.nix) specifies version 0.11.2 with no `mesonFlags` override, meaning it builds with the upstream default of `-Dsupport_setuid=false` introduced in 0.11.2. This causes the binary to explicitly refuse to run when made setuid, resulting in the error: `bwrap: setuid use of bubblewrap is not supported in this build`.
