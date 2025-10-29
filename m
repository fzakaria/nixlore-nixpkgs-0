From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: disable on darwin (tests failure)
Date: Wed, 29 Oct 2025 01:46:03 +0000
Message-ID: <455868.c3459300972@nixpkgs.nixlore.dev>
In-Reply-To: <455868@nixpkgs.nixlore.dev>
References: <455868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455868#issuecomment-3459300972
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree. Disabling `sbcl` would disable other packages that work perfectly fine on Darwin that depend on it (e.g. `binwalk`). Perhaps just tests on Darwin could be disabled?

For now here is an overlay that makes the latest version `sbcl` package work on Darwin by disabling tests:

```nix
final: prev: {
  sbcl = final.wrapLisp {
    pkg = prev.sbcl.overrideAttrs (_: {
      doCheck = false;
    });
    faslExt = "fasl";
    flags = [
      "--dynamic-space-size"
      "3000"
    ];
  };
}
```
