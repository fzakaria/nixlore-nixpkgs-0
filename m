From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] routersploit, python3Packages.threat9-test-bed: fixes
Date: Tue, 17 Mar 2026 22:19:19 +0000
Message-ID: <499454.rc2949839643@nixpkgs.nixlore.dev>
In-Reply-To: <499454.rc2949441691@nixpkgs.nixlore.dev>
References: <499454@nixpkgs.nixlore.dev> <499454.rc2949441691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499454#discussion_r2949839643
X-GitHub-Login: sarahec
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

Things done:
1. Fixed typo in commit name
2. Dropped vscode configuration from patch
3. Removed exploit qualifiers from the listed tests; they're the same on all platforms
4. Added `standard-telnetlib` to routersploit for python >= 3.13
5. Test-ran `rsf` successfully
6. Reported DSSKey issue as https://github.com/threat9/routersploit/issues/898

Thank you, once again, for your attention to the details!
