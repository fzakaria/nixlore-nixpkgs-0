From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {intel-compute-runtime{,-legacy1},intel-graphics-compiler}: drop; opencl-clang: 15.0.1 -> 21.1.0
Date: Fri, 05 Sep 2025 00:26:48 +0000
Message-ID: <440272.c3256599498@nixpkgs.nixlore.dev>
In-Reply-To: <440272@nixpkgs.nixlore.dev>
References: <440272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440272#issuecomment-3256599498
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I'd much rather we look forward to how the proposed alternative works, before jumping to conclusions, which you now did.

The proposed replacement looks something like this:

```nix
  hardware.graphics = {
    enable = true;
    extraPackages = with pkgs; [
      mesa.opencl
    ];
    extraPackages32 = with pkgs; [
      driversi686Linux.mesa.opencl
    ];
  };

  environment.variables = {
    # https://docs.mesa3d.org/envvars.html#rusticl-environment-variables
    RUSTICL_ENABLE = "iris";
  };
```
