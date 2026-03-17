From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] routersploit, python3Packages.threat9-test-bed: fixes
Date: Tue, 17 Mar 2026 20:38:08 +0000
Message-ID: <499454.rc2949441691@nixpkgs.nixlore.dev>
In-Reply-To: <499454.patch.fab265c4a0d8@nixpkgs.nixlore.dev>
References: <499454@nixpkgs.nixlore.dev> <499454.patch.fab265c4a0d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499454#discussion_r2949441691
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/routersploit/package.nix b/pkgs/by-name/ro/routersploit/package.nix
> @@ -51,14 +45,34 @@ python3.pkgs.buildPythonApplication {
> [...]
>  
> +  disabledTestPaths = [
> +    # AttributeError: module 'paramiko' has no attribute 'DSSKey'.
> +    "tests/test_exploit_scenarios.py::test_exploit_empty_response[Exploit119]"
> +    "tests/test_exploit_scenarios.py::test_exploit_error_response[Exploit119]"
> +    "tests/test_exploit_scenarios.py::test_exploit_not_found_response[Exploit119]"
> +    "tests/test_exploit_scenarios.py::test_exploit_redirect_response[Exploit119]"
> +    "tests/test_exploit_scenarios.py::test_exploit_trash_response[Exploit119]"

- For me the failing test cases are `*[Exploit0]`. Looks like that's because [`iter_modules`](https://github.com/threat9/routersploit/blob/v3.4.7/routersploit/core/exploit/utils.py#L128) is not deterministic across machines due to file ordering. Not sure we can fix this except with a patch, but that might be overkill. Otherwise I'd suggest to just disable these tests regardless of the specific test case.
- `DSSKey` was removed in paramiko 4.0.0 [from what I can tell](https://www.paramiko.org/changelog.html), so that (small) part of routersploit will inevitably be broken, but I guess that's ok given that it's already broken right now.
