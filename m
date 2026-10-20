From: "dcunited001" <dcunited001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: System.map in kernel.dev makes external modules run depmod, breaking aggregateModules (v4l2loopback)
Date: Tue, 20 Oct 2026 19:37:18 +0000
Message-ID: <576406.c6299670849@nixpkgs.nixlore.dev>
In-Reply-To: <576406@nixpkgs.nixlore.dev>
References: <576406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576406#issuecomment-6299670849
X-GitHub-Login: dcunited001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing it as well. Thanks for the explanation

```nix
  boot.kernelPackages = pkgs.linuxPackages_zen;
  boot.kernelModules = [ "v4l2loopback" ];
  boot.extraModulePackages = [ config.boot.kernelPackages.v4l2loopback ];
```
