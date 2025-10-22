From: "lunaticabs" <lunaticabs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mat4py: init at 0.6.0
Date: Wed, 22 Oct 2025 13:47:50 +0000
Message-ID: <454464.c3432459608@nixpkgs.nixlore.dev>
In-Reply-To: <454464@nixpkgs.nixlore.dev>
References: <454464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454464#issuecomment-3432459608
X-GitHub-Login: lunaticabs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you mean pip list name show modelindex when packaged from github source . (BTW, i did not find a tag in https://github.com/paperswithcode/model-index)

No, I mean the name that nix builder use.

I pushed my origin devShell config [here](https://github.com/lunaticabs/dl_vgg/tree/test). If you build this flake by `nix develop`, you will find:

```sh
error: builder for '/nix/store/w8yr2vwcfx1xqsfrjbz50dw6jb7sb7vx-python3.12-mmpretrain-1.2.0.drv' failed with exit code 1;
       last 25 log lines:
       ...not very important...
       > Checking runtime dependencies for mmpretrain-1.2.0-py2.py3-none-any.whl
       >   - model-index not installed
       For full logs, run:
         nix log /nix/store/w8yr2vwcfx1xqsfrjbz50dw6jb7sb7vx-python3.12-mmpretrain-1.2.0.drv
error: 1 dependencies of derivation '/nix/store/5qrdandzr5jysyd33kriqcdhwpsns39x-python3-3.12.11-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zzr225wnbr8ivc3ml4maw8ksmscgasxn-mmpretrain-flake-env-env.drv' failed to build
```

And If you remove the patch in config (now the nix builder will try to find "`modelindex`" for `mmpretrain` rather than "`model-index`"):

```nix
mmpretrain = python.pkgs.buildPythonPackage rec {
          pname = "mmpretrain";
          version = "1.2.0";

          # ...

          # remove following line
          # postPatch = ''
          #   sed -i 's/modelindex/model-index/g' requirements/runtime.txt
          # '';

          # ...
        };
```

The devShell build successfully.

I think this shows that the source fetched from github named "`modelindex`" in the nix builder's view. While the source fetched from PyPi named `model-index`(As the config in main branch shows).

(I also have no idea why there is no tag, so I assume it is the version on PyPi)
