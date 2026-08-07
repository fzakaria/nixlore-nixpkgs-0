From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ark: init wrapper
Date: Fri, 07 Aug 2026 21:49:16 +0000
Message-ID: <471079.c5222329657@nixpkgs.nixlore.dev>
In-Reply-To: <471079@nixpkgs.nixlore.dev>
References: <471079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471079#issuecomment-5222329657
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I think what you basically want is this:

```nix
let
  myR = rWrapper.override { packages = [rPackages.ggplot2]; };

  myArk = ark.override { R = myR; };

  kernels = jupyter-kernel.create {
    definitions = {
      r-ark = (r-ark-kernel.override { ark = myArk; }).definition;
    };
  };

in

{
  environment.sessionVariables.JUPYTER_PATH = kernels;
}
```
