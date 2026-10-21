From: "joshuakb2" <joshuakb2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: System.map in kernel.dev makes external modules run depmod, breaking aggregateModules (v4l2loopback)
Date: Wed, 21 Oct 2026 05:57:30 +0000
Message-ID: <576406.c6309178991@nixpkgs.nixlore.dev>
In-Reply-To: <576406@nixpkgs.nixlore.dev>
References: <576406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576406#issuecomment-6309178991
X-GitHub-Login: joshuakb2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using this workaround:
```nix
boot.extraModulePackages =
  let
    v4l2loopback-workaround = pkgs.runCommand "v4l2loopback-workaround" { } ''
      subdir=lib/modules/${config.boot.kernelPackages.kernel.version}
      mkdir -p $out/$subdir
      cd ${config.boot.kernelPackages.v4l2loopback}
      for f in *; do
        if [[ $f =~ ^modules ]]; then continue; fi
        cp -r $f $out/$subdir/$f
      done
    '';
  in
  [ v4l2loopback-workaround ];
```
