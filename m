From: "JohannesNakayama" <JohannesNakayama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: polybar
Date: Sat, 03 Jan 2026 15:35:31 +0000
Message-ID: <476620.c3707137132@nixpkgs.nixlore.dev>
In-Reply-To: <476620@nixpkgs.nixlore.dev>
References: <476620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476620#issuecomment-3707137132
X-GitHub-Login: JohannesNakayama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Little hack that currently works for me as a workaround in my home manager config (not a clean fix, use at your own discretion!):
```
services.polybar = {
  enable = true;
  package = pkgs.polybar.overrideAttrs (oldAttrs: {
    # find all source files and prepend the include <cstdint> header
    postPatch =
      (oldAttrs.postPatch or "")
      + ''
        find src include -type f \( -name "*.cpp" -o -name "*.hpp" \) -exec sed -i '1i#include <cstdint>' {} +
      '';
  });
};
```
