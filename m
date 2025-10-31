From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] funkwhale: init dependencies
Date: Fri, 31 Oct 2025 19:22:14 +0000
Message-ID: <453976.c3474595525@nixpkgs.nixlore.dev>
In-Reply-To: <453976@nixpkgs.nixlore.dev>
References: <453976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453976#issuecomment-3474595525
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For typesense you need my patch from [typesense/typesense-python#103](https://github.com/typesense/typesense-python/pull/103). But I also often see `tests/operations_test.py::test_snapshot` fail with `typesense.exceptions.ServerError: [Errno 500] API error.` I thought it's related to
> 
> ```
> W20251023 20:51:53.816639 18428261 default_variables.cpp:117] Fail to sscanf: Undefined error: 0 [0]
> sh: ps: command not found
> E20251023 20:51:53.818825 18428261 default_variables.cpp:232] Fail to read memory state
> sh: sysctl: command not found
> ```
> 
> but even after adding `procps` to `nativeCheckInputs` I get
> 
> ```
> E20251023 20:53:50.351596 18434080 default_variables.cpp:232] Fail to read memory state
> ps: rss: requires entitlement
> ps: vsz: requires entitlement
> ps: no valid keywords; valid keywords:
> ```
> 
> If I add `test_snapshot` to `disabledTests`, then the tests finish but afterwards the above errors are continuously printed and the build never finishes.

Can you try with the latest changes?
