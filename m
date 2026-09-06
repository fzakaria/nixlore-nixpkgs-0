From: "RohanHart" <RohanHart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-workspaces: 2025.1.5526-1 -> 2026.0.5677-1
Date: Sun, 06 Sep 2026 08:13:36 +0000
Message-ID: <558407.c5557958401@nixpkgs.nixlore.dev>
In-Reply-To: <558407@nixpkgs.nixlore.dev>
References: <558407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558407#issuecomment-5557958401
X-GitHub-Login: RohanHart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Drop this into an empty directory
``` nix
# flake.nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/f727d834373d17a090c5bcc16b0eff71660973b7";
  };

  outputs =
    { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};

      # Override FHS executable. Pick your favourite shell
      aws-workspaces = pkgs.buildFHSEnv (pkgs.aws-workspaces.args // { runScript = "bash"; });
    in
    {
      # NIXPKGS_ALLOW_UNFREE=1 nix develop --impure .
      devShells.${system}.default = aws-workspaces.env;
    };
}
```

In this particular case I've selected a commit just before the fixes. Generally that nixpkgs reference would be `github:NixOS/nixpkgs/nixos-unstable`.

Then `NIXPKGS_ALLOW_UNFREE=1 nix develop --impure .` and you're inside the FHS.

`ldd /bin/workspacesclient` gives
```
	linux-vdso.so.1 (0x00007ffff7fc2000)
	libc.so.6 => /nix/store/n51dhmdbik1kfrsm62j5knavmigwrl1a-glibc-2.42-84/lib/libc.so.6 (0x00007ffff7dac000)
	/nix/store/n51dhmdbik1kfrsm62j5knavmigwrl1a-glibc-2.42-84/lib/ld-linux-x86-64.so.2 => /nix/store/n51dhmdbik1kfrsm62j5knavmigwrl1a-glibc-2.42-84/lib64/ld-linux-x86-64.so.2 (0x00007ffff7fc4000)
```
But `ldd /lib64/x86_64-linux-gnu/workspacesclient/libdcv.so | fgrep 'not found'` shows
```
	libpcsclite.so.1 => not found
	libfido2.so.1 => not found
	liblz4.so.1 => not found
```
The only other vendored library is `/lib64/x86_64-linux-gnu/workspacesclient/gio/modules/libgioopenssl.so` so that's another to check.
