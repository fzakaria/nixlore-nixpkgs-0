From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeModulesClosure: build assembly drv on the build platform
Date: Wed, 06 May 2026 13:36:15 +0000
Message-ID: <517254.c4388602231@nixpkgs.nixlore.dev>
In-Reply-To: <517254@nixpkgs.nixlore.dev>
References: <517254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517254#issuecomment-4388602231
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're right to ask, and after re-checking I owe a correction: I cannot reproduce a failing case on stock nixpkgs with `nixpkgs.crossSystem`.

Repro on `upstream/master @ 169fe20ef5f2`:

```
nix eval --impure --expr '
  let
    pkgs = import ./. { localSystem = "x86_64-linux"; crossSystem = "aarch64-linux"; };
    shrunk = pkgs.makeModulesClosure {
      kernel = pkgs.linuxPackages.kernel;
      firmware = [];
      rootModules = [ "loop" ];
    };
  in { drvPath = shrunk.drvPath; system = shrunk.system; }
'
=> { drvPath = "/nix/store/sj4cn287q95j7n9hb087p9r2cvyw2cb9-linux-aarch64-unknown-linux-gnu-6.18.26-shrunk.drv";
     system = "x86_64-linux"; }
```

The drv already emits `system = x86_64-linux` via stdenv splicing — exactly what my patch was claiming to introduce. My "verified locally" before/after comparison was flawed: I built the cross side only with the patched tree and assumed (without testing) the upstream baseline was `aarch64-linux`.

The actual symptom I was chasing came from a project-specific pattern (single-platform host pkgs evaluated on a different build host with a shadowed `_module.args.pkgs`), not from `nixpkgs.crossSystem`. That setup is outside the supported cross-build pathway, and the right fix lives in that project, not here.

Closing as not-needed. Thanks for the careful review — saved this from being merge-noise.
