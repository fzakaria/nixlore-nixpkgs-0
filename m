From: "DrymarchonShaun" <DrymarchonShaun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] millennium: init at 3.6.2
Date: Fri, 10 Jul 2026 19:01:44 +0000
Message-ID: <538226.c4938605630@nixpkgs.nixlore.dev>
In-Reply-To: <538226@nixpkgs.nixlore.dev>
References: <538226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538226#issuecomment-4938605630
X-GitHub-Login: DrymarchonShaun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so something like this?
```nix
{
  lib,
  millennium,
  steam,
  extraPkgs ? pkgs: [ ],
  extraLibraries ? pkgs: [ ],
  extraProfile ? "",
  extraPreBwrapCmds ? "",
  extraBwrapArgs ? [ ],
  extraArgs ? "",
  extraEnv ? { },
  privateTmp ? true,
  ...
}:
steam.override (prevArgs: {
  extraPkgs = pkgs: (prevArgs.extraPkgs or (pkgs: [ ])) pkgs ++ extraPkgs pkgs;
  extraPreBwrapCmds = (prevArgs.extraPreBwrapCmds or "") + extraPreBwrapCmds;
  extraBwrapArgs = (prevArgs.extraBwrapArgs or [ ]) ++ extraBwrapArgs;
  extraArgs = (prevArgs.extraArgs or "") + extraArgs;

  # If privateTmp is false (the non-default value) in either the steam package or this package, use false
  privateTmp = (prevArgs.privateTmp or true) && privateTmp;

  extraLibraries =
    pkgs: (prevArgs.extraLibraries or (pkgs: [ ])) pkgs ++ extraLibraries pkgs ++ [ millennium ];

  extraEnv =
    (prevArgs.extraEnv or { })
    // extraEnv
    // {
      MILLENNIUM_RUNTIME_PATH = "${millennium}/lib/libmillennium_x86.so";
    };

  extraProfile =
    (prevArgs.extraProfile or "")
    + extraProfile
    + ''
      ln -sf ${millennium}/lib/libmillennium_bootstrap_x86.so "$HOME/.local/share/Steam/ubuntu12_32/libXtst.so.6"
      ln -sf ${millennium}/lib/libmillennium_bootstrap_hhx64.so "$HOME/.local/share/Steam/ubuntu12_64/libXtst.so.6"
    '';
})
```
