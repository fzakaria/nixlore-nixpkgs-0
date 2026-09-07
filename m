From: "jherland" <jherland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.skggm: init at 0.2.8-unstable-2025-06-14
Date: Mon, 07 Sep 2026 09:10:32 +0000
Message-ID: <559907.rc3948217154@nixpkgs.nixlore.dev>
In-Reply-To: <559907.rc3937684505@nixpkgs.nixlore.dev>
References: <559907@nixpkgs.nixlore.dev> <559907.rc3937684505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559907#discussion_r3948217154
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/skggm/default.nix b/pkgs/development/python-modules/skggm/default.nix
> @@ -0,0 +1,126 @@
> [...]
> +
> +    export PYTHONPATH="$testRoot:$PYTHONPATH"
> +    cd "$testRoot"
> +  '';
> +
> +  enabledTests = [
> +    "tests"
> +    "profiling-tests"

I don't think the tests use too much CPU, the whole test suite completes in about 1s now:
```
python3.14-skggm> ============================= test session starts ==============================
python3.14-skggm> platform linux -- Python 3.14.7, pytest-9.1.1, pluggy-1.6.0
python3.14-skggm> rootdir: /build/test-root
python3.14-skggm> collected 34 items / 3 deselected / 31 selected                                
python3.14-skggm> 
python3.14-skggm> profiling-tests/graphs_test.py ..........                                [ 32%]
python3.14-skggm> profiling-tests/metrics_test.py ..................                       [ 90%]
python3.14-skggm> tests/rank_correlation_test.py ...                                       [100%]
python3.14-skggm> 
python3.14-skggm> ======================= 31 passed, 3 deselected in 1.13s =======================
```
