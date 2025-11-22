From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.vllm: 0.11.0 -> 0.11.2
Date: Sat, 22 Nov 2025 18:16:29 +0000
Message-ID: <463032.rc2553286159@nixpkgs.nixlore.dev>
In-Reply-To: <463032.patch.3e1a4d4ee44d@nixpkgs.nixlore.dev>
References: <463032@nixpkgs.nixlore.dev> <463032.patch.3e1a4d4ee44d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463032#discussion_r2553286159
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
> @@ -293,38 +307,27 @@ buildPythonPackage rec {
> [...]
> -      hash = "sha256-Zi1k5wiOPjsbWHFKpcLq9Ns43wIP37Mbvesi5K80zaQ=";
> -    })
>    ];
>  
>    postPatch = ''
>      # Remove vendored pynvml entirely
>      rm vllm/third_party/pynvml.py
>      substituteInPlace tests/utils.py \

`__init__.py` was refactored into `import_utils.py`, note:
```console
[daniel@laptop:~/Source/vllm]$ git switch --detach v0.11.2
HEAD is now at 275de3417 [BugFix] Fix false assertion with spec-decode=[2,4,..] and TP>2 (#29036)


[daniel@laptop:~/Source/vllm]$ grep -R vllm.third_party.pynvml --exclude-dir=.git
tests/utils.py:    from vllm.third_party.pynvml import (
vllm/utils/import_utils.py:    import vllm.third_party.pynvml as pynvml
```
