From: "cakeforcat" <cakeforcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.lenovo-legion-module: install module through modules_install
Date: Mon, 26 Oct 2026 15:10:08 +0000
Message-ID: <575468.c6419527450@nixpkgs.nixlore.dev>
In-Reply-To: <575468@nixpkgs.nixlore.dev>
References: <575468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575468#issuecomment-6419527450
X-GitHub-Login: cakeforcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for anyone just wanting an overlay:
```
(final: prev: {
  linuxPackages = prev.linuxPackages.extend (
    final': prev': {
      lenovo-legion-module = prev'.lenovo-legion-module.overrideAttrs (old: {
        makeFlags = old.makeFlags ++ [
          "INSTALL_MOD_PATH=${placeholder "out"}"
          "DEPMOD=true"
        ];
        installTargets = [ "modules_install" ];
        installFlags = [
          "-C"
          "${prev'.kernel.dev}/lib/modules/${prev'.kernel.modDirVersion}/build"
          "M=$(PWD)"
        ];
      });
    }
  );
})
```
