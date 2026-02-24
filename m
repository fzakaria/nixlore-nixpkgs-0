From: "elisaado" <elisaado@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.plotly: cleanup, fix build
Date: Tue, 24 Feb 2026 13:25:04 +0000
Message-ID: <493484.c3951809917@nixpkgs.nixlore.dev>
In-Reply-To: <493484@nixpkgs.nixlore.dev>
References: <493484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493484#issuecomment-3951809917
X-GitHub-Login: elisaado
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, the build still seems to fail on `aarch64-linux` with `python3.13-plotly-6.5.2` from this branch. The package builds correctly, then tries to run tests, and then crashes or gets killed;
```
/nix/store/34a9zlxnaq23x3rnfwr3xlac9nkmdvr8-pytest-check-hook/nix-support/setup-hook: line 23:  5088 Aborted                    (core dumped) /nix/store/jbxc3f1gbnnx5wwhby9z56w95k44n0sw-python3-3.13.12/bin/python3.....
```
Edit: ah, found the issue that's preventing the tests (and thus the build) from finishing on aarch64-linux

`plotly> <jemalloc>: Unsupported system page size`
