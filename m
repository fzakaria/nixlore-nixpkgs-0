From: "xvrdm" <xvrdm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quarto: 1.7.34 -> 1.8.26
Date: Tue, 18 Nov 2025 08:31:54 +0000
Message-ID: <460030.c3546176542@nixpkgs.nixlore.dev>
In-Reply-To: <460030@nixpkgs.nixlore.dev>
References: <460030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460030#issuecomment-3546176542
X-GitHub-Login: xvrdm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just FYI, in case this can be solved via this PR.

I tried the PR and got quarto 1.8.26 without issues. 
But I also noticed a problem (already happening with the quarto available in 25.05): when trying to run a notebook using python blocks with params from a yaml file (i.e. `--execute-params`), the command fails and says it cannot find `papermill`.

Reproducible example: https://gitlab.com/xvrdm/quarto-papermill-nix#
Quarto command:

```
$ quarto render test.qmd --execute-params test_params.yml

Starting python3 kernel...ERROR:

The papermill package is required for processing --execute-params
```

Debug info (looks like quarto sees its own version of python):

```
$ jupyter kernelspec list
Available kernels:
  python3    /nix/store/l9z52v6ihhixxl3r28gazrd2rkksrapk-python3-3.13.5-env/share/jupyter/kernels/python3

$ quarto check jupyter
Quarto 1.8.26
[✓] Checking Python 3 installation....OK
      Version: 3.13.9
      Path: /nix/store/pharrjs4pf1ccd5g9r4c1z19wb23p1bs-python3-3.13.9-env/bin/python3
      Jupyter: 5.8.1
      Kernels: python3

[✓] Checking Jupyter engine render....OK
```

Potentially related issues:
- https://github.com/orgs/quarto-dev/discussions/5833
- https://github.com/orgs/quarto-dev/discussions/4040
